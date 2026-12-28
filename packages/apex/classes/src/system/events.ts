// Platform events in Apex: EventBus.publish, publishWithAccessLevel with its publish callbacks, and Test.getEventBus().deliver (docs/explanation/design/saves.md; cases events/*).
import { orgRun, saveHost } from '../apex-host/index.ts';
import { resultValue } from '../database/database-results.ts';
import { checkAccessLevel, withAccessLevels } from '../database/access-level.ts';
import { NotImplementedError, defineNativeClasses, integer, isPlatformEvent, nullPointer, sobjectOf, string, type ApexObject, type NativeClassDef, type NativeContext, type Value } from '@napex/apex-model';
import { deliverEvents, publishChecked, publishWithCallback, subscriberContext, setResumeCheckpoint, subscriberCount, type PublishCallback, type RowResult, type SubscriberContext } from '@napex/org/saving';

const eventsOf = (ctx: NativeContext, value: Value, isList: boolean): ApexObject[] => {
  if (value === null || value.t !== 'Ref') throw nullPointer();
  const items = isList ? ctx.items(value) : [value];
  if (!items) throw new NotImplementedError('EventBus.publish with a list of this kind', ctx.loc);
  return items.map((v) => {
    if (v === null || v.t !== 'Ref' || !sobjectOf(v.v)) throw new NotImplementedError('EventBus.publish with null in the list', ctx.loc);
    if (!isPlatformEvent(sobjectOf(v.v)!.describe)) throw new NotImplementedError('publishing an SObject that is not a platform event', ctx.loc);
    return v.v;
  });
};

function publishEvents(ctx: NativeContext, events: ApexObject[]): RowResult[] {
  const runs: ApexObject[][] = [];
  for (const e of events) {
    const last = runs[runs.length - 1];
    if (last && sobjectOf(last[0]!)!.describe.name === sobjectOf(e)!.describe.name) last.push(e);
    else runs.push([e]);
  }
  return runs.flatMap((rows) => publishChecked(saveHost(ctx), { verb: 'insert', rows, allOrNone: false, entry: 'eventBus' }));
}

const saveResults = (ctx: NativeContext, results: readonly RowResult[]): Value[] => results.map((res) => resultValue(ctx, 'SaveResult', res));

const publish = (ctx: NativeContext, value: Value, isList: boolean): Value[] => saveResults(ctx, publishEvents(ctx, eventsOf(ctx, value, isList)));

function publishWithAccessLevel(ctx: NativeContext, value: Value, isList: boolean, level: Value): Value[] {
  const events = eventsOf(ctx, value, isList);
  checkAccessLevel(ctx, level, 2);
  return saveResults(ctx, publishEvents(ctx, events));
}

function publishWithAccessLevelAndCallback(ctx: NativeContext, value: Value, isList: boolean, callback: Value, level: Value): Value[] {
  checkAccessLevel(ctx, level, 3);
  const events = eventsOf(ctx, value, isList);
  const asked: PublishCallback | null = callback && {
    implements: (type) => ctx.instanceOf(callback, type),
    succeeded: (uuids) => void ctx.call(callback, 'onSuccess', [ctx.newObject({ name: 'EventBus.SuccessResult', args: [] }, { uuids })]),
  };
  return saveResults(ctx, publishWithCallback(orgRun(ctx), events, asked, () => publishEvents(ctx, events)));
}

const publishResult: NativeClassDef = {
  namespace: 'EventBus',
  instance: { getEventUuids: { params: [], returns: 'List<String>', impl: (ctx, self) => ctx.listOf('String', ((self as { v: ApexObject }).v.native as { uuids: string[] }).uuids.map(string)) } },
};

const stringOrNull = (text: string | null): Value => (text === null ? null : string(text));

export const eventsClasses = defineNativeClasses({
  name: 'apex-classes/events',
  register(r) {
    r.defineClass('EventBus', {
      namespace: 'System',
      statics: withAccessLevels({
        publish: [
          { params: ['SObject'], returns: 'Database.SaveResult', impl: (ctx, [event]) => publish(ctx, event ?? null, false)[0]! },
          { params: ['List<SObject>'], returns: 'List<Database.SaveResult>', impl: (ctx, [events]) => ctx.listOf('Database.SaveResult', publish(ctx, events ?? null, true)) },
        ],
        publishWithAccessLevel: [
          { params: ['SObject', 'System.AccessLevel'], returns: 'Database.SaveResult', impl: (ctx, [event, level]) => publishWithAccessLevel(ctx, event ?? null, false, level ?? null)[0]! },
          { params: ['List<SObject>', 'System.AccessLevel'], returns: 'List<Database.SaveResult>', impl: (ctx, [events, level]) => ctx.listOf('Database.SaveResult', publishWithAccessLevel(ctx, events ?? null, true, level ?? null)) },
          { params: ['SObject', 'Object', 'System.AccessLevel'], returns: 'Database.SaveResult', impl: (ctx, [event, callback, level]) => publishWithAccessLevelAndCallback(ctx, event ?? null, false, callback ?? null, level ?? null)[0]! },
          { params: ['List<SObject>', 'Object', 'System.AccessLevel'], returns: 'List<Database.SaveResult>', impl: (ctx, [events, callback, level]) => ctx.listOf('Database.SaveResult', publishWithAccessLevelAndCallback(ctx, events ?? null, true, callback ?? null, level ?? null)) },
        ],
      }),
    });
    for (const name of ['EventPublishSuccessCallback', 'EventPublishFailureCallback']) r.defineClass(name, { namespace: 'EventBus' });
    for (const name of ['SuccessResult', 'FailureResult']) r.defineClass(name, publishResult);
    r.defineClass('eventbus.TriggerContext', {
      statics: {
        currentContext: {
          params: [],
          returns: 'eventbus.TriggerContext',
          impl: (ctx) => ctx.newObject({ name: 'eventbus.TriggerContext', args: [] }, subscriberContext(orgRun(ctx), ctx.runningTest(), ctx.loc)),
        },
      },
      instance: {
        setResumeCheckpoint: {
          params: ['String'],
          returns: 'void',
          impl: (ctx, self, [replayId]) => setResumeCheckpoint((self as { v: ApexObject }).v.native as SubscriberContext, replayId ? ctx.toString(replayId) : null, ctx.loc),
        },
        getResumeCheckpoint: {
          params: [],
          returns: 'String',
          impl: (_, self) => stringOrNull(((self as { v: ApexObject }).v.native as SubscriberContext).checkpoint),
        },
      },
      getters: {
        retries: { type: 'Integer', get: (self, ctx) => integer(subscriberCount(self.native as SubscriberContext, ctx.loc, (message) => ctx.warn(message)).retries) },
        lastError: { type: 'String', get: (self, ctx) => stringOrNull(subscriberCount(self.native as SubscriberContext, ctx.loc, (message) => ctx.warn(message)).lastError) },
      },
      unreadableFields: ['resumeCheckpoint'],
    });
    r.defineClass('TestBroker', {
      namespace: 'EventBus',
      instance: { deliver: { params: [], returns: 'void', impl: (ctx) => deliverEvents(orgRun(ctx), saveHost(ctx)) } },
    });
    r.defineClass('Test', {
      namespace: 'System',
      statics: {
        getEventBus: { params: [], returns: 'EventBus.TestBroker', impl: (ctx) => ctx.newObject({ name: 'EventBus.TestBroker', args: [] }, {}) },
      },
    });
  },
});
