import { NotImplementedError, ref, type ApexObject, type NativeClassDef, type NativeContext, type NativeInstanceMethod } from '@napex/apex-model';

type Getters = NonNullable<NativeClassDef['getters']>;
type Methods = Record<string, NativeInstanceMethod>;

function unanswered(className: string, name: string, type: string): Getters[string] {
  return {
    type,
    get: (_self: ApexObject, ctx: NativeContext) => {
      throw new NotImplementedError(`field '${name}' on Schema.${className}`, ctx.loc);
    },
  };
}

export function readAsProperties(className: string, instance: Methods, gaps: Record<string, string> = {}): { instance: Methods; getters: Getters } {
  const getters: Getters = Object.fromEntries(Object.entries(gaps).map(([name, type]) => [name, unanswered(className, name, type)]));
  for (const [method, { returns, impl }] of Object.entries(instance)) {
    const name = /^(?:get|is)([A-Z]\w*)$/.exec(method)?.[1];
    if (name) getters[name] = { type: returns, get: (self, ctx) => impl(ctx, ref(self), []) ?? null };
  }
  return { instance, getters };
}
