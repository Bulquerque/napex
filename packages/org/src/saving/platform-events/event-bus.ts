// The event bus: the write adapter for `__e` objects, owning the publish queue, event Ids and ReplayIds, and delivery to after insert triggers and flows in a test (docs/explanation/design/saves.md).
import type { DeliveryHost } from '../save-host.ts';
import { randomUUID } from 'node:crypto';
import {
  ApexException,
  NotImplementedError,
  datetimeValue,
  double,
  findField,
  getField,
  nowMs,
  setField,
  sobjectOf,
  string,
  uncatchableException,
  type ApexObject,
  type SObjectDescribe,
  type RunnableTrigger,
  type SObjectState,
  type SourceLoc,
  type Value,
} from '@napex/apex-model';
import type { RowResult } from '../order-of-execution/types.ts';
import { inLimitContext, rowsNamed, runAs, runAsUser, type OrgRun, runningTrigger, runningUserId, stringField, subscriberOf, undoPoint } from '../../records/index.ts';
import { runTriggerEvent } from '../order-of-execution/trigger-event.ts';
import { startEventFlows } from './event-flows.ts';

export const queuedEvents = (run: OrgRun): readonly ApexObject[] => run.events.queue;

export function unrunEvents(run: OrgRun): string[] {
  const names = new Set(queuedEvents(run).map((e) => sobjectOf(e)!.describe.name));
  return [...names].map((name) => `${name} was published; its triggers and flows do not run in a component preview`);
}

const eventId = (n: number, prefix = 'e00'): string => `${prefix}xx${String(n).padStart(10, '0')}AAA`;

export const enqueued = () => ({ code: 'OPERATION_ENQUEUED', message: randomUUID(), fields: [] as string[] });

export function enqueueEvent(run: OrgRun, event: ApexObject, position: number, now: Value): string {
  const state = run.events;
  const held = sobjectOf(event)!;
  const uuidField = findField(held.describe, 'EventUuid');
  const uuid = uuidField && getField(held, uuidField)?.t === 'String' ? (getField(held, uuidField) as { v: string }).v : randomUUID();
  if (uuidField) setField(held, uuidField, string(uuid));
  const id = eventId(position, held.describe.keyPrefix);
  const replay = (state.published.get(held.describe.name) ?? 0) + 1;
  state.published.set(held.describe.name, replay);
  held.eventId = id;
  const copy = run.host.copy({ t: 'Ref', v: event } as Value) as { v: ApexObject };
  const s = sobjectOf(copy.v)!;
  const platformSet: [string, Value][] = [
    ['ReplayId', string(String(replay))],
    ['EventUuid', string(uuid)],
    ['CreatedDate', now ?? datetimeValue(nowMs())],
    ['CreatedById', string(runningUserId(run))],
  ];
  for (const [name, v] of platformSet) {
    const f = findField(s.describe, name);
    if (f) setField(s, f, v);
  }
  for (const slot of s.fields.values()) {
    if (slot.value?.t === 'Integer' || slot.value?.t === 'Long') slot.value = double(Number(slot.value.v));
    else if (slot.value?.t === 'Decimal') slot.value = double(slot.value.v.toNumber());
  }
  state.queue.push(copy.v);
  return id;
}

const CALLBACKS = ['EventBus.EventPublishSuccessCallback', 'EventBus.EventPublishFailureCallback'] as const;

export interface PublishCallback {
  implements(type: (typeof CALLBACKS)[number]): boolean;
  succeeded(eventUuids: string[]): void;
}

export function publishWithCallback(run: OrgRun, events: readonly ApexObject[], callback: PublishCallback | null, publish: () => RowResult[]): RowResult[] {
  if (!events.length) return [];
  if (!callback || !CALLBACKS.some((type) => callback.implements(type))) {
    throw uncatchableException('System.UnexpectedException', 'Something went wrong while attempting to publish events with a callback. Try again later.');
  }
  if (new Set(events.map((e) => sobjectOf(e)!.describe.name)).size > 1) {
    throw uncatchableException('System.UnexpectedException', 'All events in the sObject list must be from the same event topic to use the publish callback');
  }
  return awaitPublish(run, events, publish(), (uuids) => {
    if (callback.implements(CALLBACKS[0])) callback.succeeded(uuids);
  });
}

function awaitPublish(run: OrgRun, events: readonly ApexObject[], results: readonly RowResult[], callback: (eventUuids: string[]) => void): RowResult[] {
  const uuids: string[] = [];
  const answers = results.map((result, i) => {
    if (!result.success) return result;
    const s = sobjectOf(events[i]!)!;
    const uuid = (getField(s, findField(s.describe, 'EventUuid')!) as { v: string }).v;
    uuids.push(uuid);
    return { ...result, errors: [{ code: 'OPERATION_WITH_CALLBACK_ENQUEUED', message: uuid, fields: [] }] };
  });
  if (uuids.length) run.events.callbacks.push(() => callback(uuids));
  return answers;
}

const automatedProcess = (run: OrgRun) => rowsNamed(run, 'User').find((u) => stringField(u, 'UserType') === 'AutomatedProcess');

function runPublishCallback(run: OrgRun, callback: () => void): void {
  const automated = automatedProcess(run);
  if (!automated) throw new NotImplementedError('an Apex publish callback in an org with no Automated Process user');
  try {
    runAs(run, automated.id, callback);
  } catch (e) {
    if (!(e instanceof ApexException)) throw e;
    if (e.uncatchable) throw new NotImplementedError(`an Apex publish callback that ends in an uncatchable ${e.type}`);
  }
}

const LAST_RETRY = 9;

export interface SubscriberContext {
  retries: number;
  lastError: string | null;
}

export function subscriberContext(run: OrgRun, runningTest: boolean, loc: SourceLoc): SubscriberContext {
  const trigger = runningTrigger(run);
  const subscribed = trigger && run.events.subscribers.get(trigger.trigger);
  if (subscribed) return { retries: subscribed.retries, lastError: subscribed.lastError };
  if (trigger) throw new NotImplementedError('EventBus.TriggerContext in a trigger that is not on a platform event', loc);
  if (runningTest) throw new NotImplementedError('EventBus.TriggerContext in a test outside a platform event trigger', loc);
  return { retries: 0, lastError: null };
}

export function deliverEvents(run: OrgRun, host: DeliveryHost): void {
  deliverBeforeFlows(run, host)();
}

export function deliverBeforeFlows(run: OrgRun, host: DeliveryHost): () => void {
  for (const callback of run.events.callbacks.splice(0)) runPublishCallback(run, callback);
  const byType = new Map<string, ApexObject[]>();
  const published = run.events.queue.splice(0);
  for (const e of published) {
    const name = sobjectOf(e)!.describe.name;
    byType.set(name, [...(byType.get(name) ?? []), e]);
  }
  let waiting = false;
  for (const { held } of run.events.subscribers.values()) {
    waiting ||= held.length > 0;
    const name = held[0] && sobjectOf(held[0])!.describe.name;
    if (name && !byType.has(name)) byType.set(name, []);
  }
  if (waiting && byType.size > 1) throw new NotImplementedError('the delivery order of events of several types while a subscriber waits to be run again', host.loc);
  for (const [type, batch] of byType) inLimitContext(run, 'event', () => deliverBatch(run, host, type, batch));
  return () => {
    const types = [...byType.keys()];
    if (types.length > 1 && [...byType.values()].some((batch) => batch.length && sobjectOf(batch[0]!)!.describe.eventFlows?.length)) host.warn(`events of ${types.join(', ')} are delivered together: the org promises no order between them, and this run took them in this one`);
    for (const batch of byType.values()) if (batch.length) startEventFlows(run, host, batch);
  };
}

function deliverBatch(run: OrgRun, host: DeliveryHost, type: string, batch: ApexObject[]): void {
  const d = sobjectOf(batch[0] ?? heldOf(run, type))!.describe;
  for (const e of batch) sobjectOf(e)!.readOnly = true;
  for (const trigger of host.triggers.on(d.name, 'after insert')) deliverTo(run, trigger, d, batch);
}

const heldOf = (run: OrgRun, type: string): ApexObject => [...run.events.subscribers.values()].flatMap((s) => s.held).find((e) => sobjectOf(e)!.describe.name === type)!;

function deliverTo(run: OrgRun, trigger: RunnableTrigger, d: SObjectDescribe, batch: ApexObject[]): void {
  const subscriber = subscriberOf(run, trigger.name);
  run.events.subscribers.set(trigger.name, subscriber);
  const news = [...subscriber.held, ...batch];
  if (!news.length) return;
  const automated = automatedProcess(run);
  if (!automated) throw new NotImplementedError(`the trigger ${trigger.name} on ${d.name} in an org with no Automated Process user`);
  const newIds = news.map((e) => eventId(replayOf(d, e), d.keyPrefix));
  const before = undoPoint(run);
  const failure = runAsUser(run, automated.id, () => runTriggerEvent(run, [trigger], { object: d.name, op: 'insert', before: false, news, olds: null, newIds, oldIds: null }, 'stop'));
  subscriber.held = [];
  if (!failure?.retry) return;
  before.refuse();
  if (subscriber.retries === LAST_RETRY) Object.assign(subscriber, { retries: 0, lastError: null });
  else Object.assign(subscriber, { retries: subscriber.retries + 1, lastError: failure.retry.message, held: news });
}

const replayOf = (d: SObjectDescribe, e: ApexObject): number => {
  const s: SObjectState = sobjectOf(e)!;
  return Number((getField(s, findField(d, 'ReplayId')!) as { v: string }).v);
};

export const publishedId = (event: ApexObject): string | null => sobjectOf(event)?.eventId ?? null;
