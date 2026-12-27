import { NotImplementedError, boolean, defineNativeClasses, denotedType, integer, nativeState as stateOf, nullPointer, string, unsupportedInJson, type NativeContext, type Value } from '@napex/apex-model';
import { readOnlyMap } from '@napex/apex-values';
import { continuationCallback, continuationResponse, nextLabel, setContinuationResponse, type ContinuationCounter, type Controller, type Responses } from '@napex/org/records';

interface Requests {
  requests: Map<string, Value>;
  hash: number;
}

const RESPONSES = {};
const COUNTER = {};
const HASHES = {};

const requestsOf = (self: Value) => stateOf<Requests>(self);
const responses = (ctx: NativeContext): Responses => ctx.runState(RESPONSES, () => new Map());
const counter = (ctx: NativeContext): ContinuationCounter => ctx.classState(COUNTER, () => ({ made: 0 }));

function addRequest(ctx: NativeContext, self: Value, request: Value): Value {
  const label = nextLabel(counter(ctx), request);
  requestsOf(self).requests.set(label, request);
  return string(label);
}

function textOf(ctx: NativeContext, self: Value): string {
  const fields = self?.t === 'Ref' ? self.v.fields : undefined;
  return `Continuation:[ContinuationMethod: ${ctx.toString(fields?.get('continuationMethod') ?? null)}, Timeout: ${ctx.toString(fields?.get('timeout') ?? null)}]`;
}

function controllerOf(ctx: NativeContext, controller: Value): Controller {
  const object = controller?.t === 'Ref' ? controller.v : undefined;
  const denoted = object && denotedType(object);
  return {
    methods: (name) => (object ? ctx.userMethods(object, name) : null),
    namesClass: () => {
      const type = denoted && ctx.blankObject(denoted);
      return type?.t === 'Ref' && ctx.userMethods(type.v, '') !== null;
    },
  };
}

function testOnly(ctx: NativeContext, call: string): void {
  if (!ctx.runningTest()) throw new NotImplementedError(`${call} outside a test`, ctx.loc);
}

function invoke(ctx: NativeContext, controller: Value, continuation: Value): Value {
  testOnly(ctx, 'Test.invokeContinuationMethod');
  const method = continuation?.t === 'Ref' ? (continuation.v.fields.get('continuationMethod') ?? null) : null;
  return continuationCallback({ controller, continuation, method }, controllerOf(ctx, controller), ctx.loc).call();
}

export const continuationClasses = defineNativeClasses({
  name: 'apex-classes/continuation',
  register(r) {
    r.defineClass('Continuation', {
      namespace: 'System',
      fields: { continuationMethod: 'String', timeout: 'Integer', state: 'Object' },
      unreadableFields: ['state'],
      written: (_, __, field, value) => {
        if (field === 'timeout' && value === null) throw nullPointer();
        return value;
      },
      memberLookup: () => undefined,
      json: unsupportedInJson('Type unsupported in JSON: common.apex.api.continuation.Continuation'),
      constructors: [
        {
          params: ['Integer'],
          impl: (ctx, self, [timeout]) => {
            if (!timeout) throw nullPointer();
            self.fields.set('timeout', timeout);
            self.native = { requests: new Map(), hash: ++ctx.runState(HASHES, () => ({ made: 0 })).made } satisfies Requests;
          },
        },
      ],
      statics: {
        getResponse: { params: ['String'], returns: 'HttpResponse', impl: (ctx, [label]) => continuationResponse(responses(ctx), label ?? null, ctx.loc) },
      },
      instance: {
        toString: {
          params: [],
          returns: 'String',
          impl: (ctx: NativeContext, self: Value) => string(textOf(ctx, self)),
        },
        equals: { params: ['Object'], returns: 'Boolean', impl: (_: NativeContext, self: Value, [other]: Value[]) => boolean(other?.t === 'Ref' && self?.t === 'Ref' && other.v === self.v) },
        hashCode: { params: [], returns: 'Integer', impl: (_: NativeContext, self: Value) => integer(requestsOf(self).hash) },
        addHttpRequest: { params: ['HttpRequest'], returns: 'String', impl: (ctx, self, [request]) => addRequest(ctx, self, request ?? null) },
        getRequests: {
          params: [],
          returns: 'Map<String,HttpRequest>',
          impl: (ctx, self) =>
            readOnlyMap(ctx, { name: 'String', args: [] }, { name: 'HttpRequest', args: [] }, [...requestsOf(self).requests].map(([label, request]) => [string(label), request])),
        },
      },
    });

    r.defineClass('Test', {
      namespace: 'System',
      statics: {
        setContinuationResponse: {
          params: ['String', 'HttpResponse'],
          returns: 'void',
          impl: (ctx, [label, response]) => {
            testOnly(ctx, 'Test.setContinuationResponse');
            setContinuationResponse(responses(ctx), label ?? null, response ?? null, ctx.loc);
          },
        },
        invokeContinuationMethod: {
          params: ['Object', 'Continuation'],
          returns: 'Object',
          impl: (ctx, [controller, continuation]) => invoke(ctx, controller ?? null, continuation ?? null),
        },
      },
    });
  },
});
