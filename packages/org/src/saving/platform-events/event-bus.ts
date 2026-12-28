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
import { inLimitContext, rowsNamed, runAs, runAsUser, type LastRunSaw, type OrgRun, type SubscriberRun, runningTrigger, runningUserId, stringField, subscriberOf, undoPoint } from '../../records/index.ts';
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

const NOTHING_SEEN: LastRunSaw = { retries: 0, lastError: null, unordered: false };

export interface SubscriberContext extends LastRunSaw {
  checkpoint: string | null;
  run?: SubscriberRun;
  beforeAnyRun?: true;
}

export function subscriberContext(run: OrgRun, runningTest: boolean, loc: SourceLoc): SubscriberContext {
  const trigger = runningTrigger(run);
  const subscribed = trigger && run.events.subscribers.get(trigger.trigger);
  if (subscribed) return { retries: subscribed.retries, lastError: subscribed.lastError, unordered: false, checkpoint: null, run: subscribed.running! };
  if (trigger) throw new NotImplementedError('EventBus.TriggerContext in a trigger that is not on a platform event', loc);
  if (!runningTest) return { ...NOTHING_SEEN, checkpoint: null };
  const { saw } = run.host.lastEventTriggerRun();
  return saw ? { ...saw, checkpoint: null } : { ...NOTHING_SEEN, checkpoint: null, beforeAnyRun: true };
}

const BEFORE_ANY_RUN =
  'EventBus.TriggerContext retries and lastError were read before any event trigger ran in the test class: the answer is 0 and null, as in the org when the class runs on its own. In a run of several classes the org may answer what the event triggers of another class left';

export function subscriberCount(context: SubscriberContext, loc: SourceLoc, warn: (message: string) => void): LastRunSaw {
  if (context.beforeAnyRun) warn(BEFORE_ANY_RUN);
  if (context.unordered) throw new NotImplementedError('EventBus.TriggerContext after triggers of one delivery that saw different retries, in an order the org does not promise', loc);
  return context;
}

export function setResumeCheckpoint(context: SubscriberContext, replayId: string | null, loc: SourceLoc): void {
  const { run } = context;
  if (run?.ended) throw new NotImplementedError('EventBus.TriggerContext.setResumeCheckpoint after the trigger run of the context ended', loc);
  if (replayId === null || !run?.replayIds.includes(replayId)) {
    context.checkpoint = null;
    throw new ApexException('eventbus.InvalidReplayIdException', String(replayId), loc);
  }
  context.checkpoint = replayId;
  run.resume = replayId;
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
  const seen: LastRunSaw[] = [];
  for (const [type, batch] of byType) inLimitContext(run, 'event', () => seen.push(...deliverBatch(run, host, type, batch)));
  const [first] = seen;
  if (first) run.host.lastEventTriggerRun().saw = { ...first, unordered: seen.some((c) => c.retries !== first.retries || c.lastError !== first.lastError) };
  return () => {
    const types = [...byType.keys()];
    if (types.length > 1 && [...byType.values()].some((batch) => batch.length && sobjectOf(batch[0]!)!.describe.eventFlows?.length)) host.warn(`events of ${types.join(', ')} are delivered together: the org promises no order between them, and this run took them in this one`);
    for (const batch of byType.values()) if (batch.length) startEventFlows(run, host, batch);
  };
}

function deliverBatch(run: OrgRun, host: DeliveryHost, type: string, batch: ApexObject[]): LastRunSaw[] {
  const d = sobjectOf(batch[0] ?? heldOf(run, type))!.describe;
  for (const e of batch) sobjectOf(e)!.readOnly = true;
  return host.triggers.on(d.name, 'after insert').flatMap((trigger) => deliverTo(run, trigger, d, batch) ?? []);
}

const heldOf = (run: OrgRun, type: string): ApexObject => [...run.events.subscribers.values()].flatMap((s) => s.held).find((e) => sobjectOf(e)!.describe.name === type)!;

function deliverTo(run: OrgRun, trigger: RunnableTrigger, d: SObjectDescribe, batch: ApexObject[]): LastRunSaw | undefined {
  const subscriber = subscriberOf(run, trigger.name);
  run.events.subscribers.set(trigger.name, subscriber);
  const news = [...subscriber.held, ...batch];
  if (!news.length) return;
  const automated = automatedProcess(run);
  if (!automated) throw new NotImplementedError(`the trigger ${trigger.name} on ${d.name} in an org with no Automated Process user`);
  const newIds = news.map((e) => eventId(replayOf(d, e), d.keyPrefix));
  const before = undoPoint(run);
  const saw: LastRunSaw = { retries: subscriber.retries, lastError: subscriber.lastError, unordered: false };
  const current: SubscriberRun = { replayIds: news.map((e) => String(replayOf(d, e))), resume: null, ended: false };
  subscriber.running = current;
  const failure = runAsUser(run, automated.id, () => runTriggerEvent(run, [trigger], { object: d.name, op: 'insert', before: false, news, olds: null, newIds, oldIds: null }, 'stop'));
  current.ended = true;
  subscriber.held = [];
  if (current.resume !== null) subscriber.held = news.slice(current.replayIds.indexOf(current.resume) + 1);
  if (current.resume !== null || !failure?.retry) return saw;
  before.refuse();
  if (subscriber.retries === LAST_RETRY) Object.assign(subscriber, { retries: 0, lastError: null });
  else Object.assign(subscriber, { retries: subscriber.retries + 1, lastError: failure.retry.message, held: news });
  return saw;
}

const replayOf = (d: SObjectDescribe, e: ApexObject): number => {
  const s: SObjectState = sobjectOf(e)!;
  return Number((getField(s, findField(d, 'ReplayId')!) as { v: string }).v);
};

export const publishedId = (event: ApexObject): string | null => sobjectOf(event)?.eventId ?? null;
