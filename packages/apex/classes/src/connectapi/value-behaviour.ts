import { LATEST_API_VERSION, NotImplementedError, double, javaHash, string, type ApexObject, type JsonValue, type NativeContext, type NativeInstanceMethod, type Value } from '@napex/apex-model';

import type { ValueProperty } from './value-types.ts';

export interface ValueShape {
  name: string;
  output: boolean;
  properties: Record<string, ValueProperty>;
}

export const shapes = new Map<string, ValueShape>();

const versionOf = (ctx: NativeContext): number => ctx.callerApiVersion() ?? LATEST_API_VERSION;

const FIRST_RECORDED_VERSION = 55;

interface Built {
  version: number;
}

export const builtNow = (ctx: NativeContext): Built => ({ version: versionOf(ctx) });

function buildVersion(ctx: NativeContext, self: ApexObject): number {
  const { version } = self.native as Built;
  const reader = versionOf(ctx);
  if (version !== reader) throw new NotImplementedError(`the build version of a ${self.type.name} made at API version ${version} and read at ${reader}`, ctx.loc);
  return version;
}

function printedProperties(ctx: NativeContext, shape: ValueShape): string[] {
  const version = versionOf(ctx);
  const names = Object.keys(shape.properties).sort();
  if (version === LATEST_API_VERSION) return names;
  const shown = names.filter((p) => (shape.properties[p]!.since ?? Infinity) <= version);
  const recorded = version >= FIRST_RECORDED_VERSION && names.every((p) => shape.properties[p]!.since) && (shape.output || shown.length === names.length);
  if (!recorded) throw new NotImplementedError(`printing a ${shape.name} at API version ${version}`, ctx.loc);
  return shown;
}

const read = (self: ApexObject, property: string): Value => self.fields.get(property) ?? null;

const objectOf = (v: Value): ApexObject => (v as { t: 'Ref'; v: ApexObject }).v;

const shapeOf = (v: Value): ValueShape | undefined => (v?.t === 'Ref' ? shapes.get(v.v.type.name) : undefined);

function same(ctx: NativeContext, a: Value, b: Value): boolean {
  if (a === null || b === null) return a === b;
  const shape = shapeOf(a);
  const other = shapeOf(b);
  if (shape && other) return objectOf(a) === objectOf(b) || (shape === other && Object.keys(shape.properties).every((p) => same(ctx, read(objectOf(a), p), read(objectOf(b), p))));
  if (shape || other) throw new NotImplementedError(`comparing a ${(shape ?? other)!.name} with a value of another kind`, ctx.loc);
  if (a.t === 'String') return b.t === 'String' && a.v === b.v;
  if (a.t !== 'Ref' || b.t !== 'Ref') return ctx.equals(a, b);
  if (a.v === b.v) return true;
  const items = ctx.items(a);
  if (items) {
    const others = ctx.items(b);
    return others?.length === items.length && items.every((item, i) => same(ctx, item, others[i]!));
  }
  const entries = ctx.entries(a);
  if (entries) {
    const others = ctx.entries(b);
    return others?.length === entries.length && entries.every(([key, value]) => others.some(([k, v]) => same(ctx, key, k) && same(ctx, value, v)));
  }
  return ctx.equals(a, b);
}

function hash(ctx: NativeContext, v: Value): number {
  if (v === null) return 0;
  if (v.t === 'String') return javaHash(v.v);
  const combine = (hashes: number[]) => hashes.reduce((h, x) => (Math.imul(31, h) + x) | 0, 1);
  const shape = shapeOf(v);
  if (shape && v.t === 'Ref') return combine([javaHash(shape.name), ...Object.keys(shape.properties).map((p) => hash(ctx, read(v.v, p)))]);
  const items = ctx.items(v);
  if (items) return combine(items.map((item) => hash(ctx, item)));
  const entries = ctx.entries(v);
  if (entries) return entries.reduce((h, [key, value]) => (h + (hash(ctx, key) ^ hash(ctx, value))) | 0, 0);
  return ctx.hashCode(v);
}

function inOneOrder(keys: Value[]): boolean {
  if (keys.length < 2) return keys[0] !== null;
  const texts = keys.map((key) => (key?.t === 'String' ? key.v : '')).sort();
  return !keys.includes(null) && texts.every((text, i) => !i || texts[i - 1]!.toLowerCase() < text.toLowerCase());
}

function printed(ctx: NativeContext, v: Value): string {
  const entries = v === null ? undefined : ctx.entries(v);
  if (!entries) return ctx.toString(v);
  if (!inOneOrder(entries.map(([key]) => key))) throw new NotImplementedError('printing a map of a ConnectApi value whose keys are null or differ in case', ctx.loc);
  const lines = entries.map(([key, value]) => [ctx.toString(key), ctx.toString(value)] as const).sort(([a], [b]) => (a < b ? -1 : a > b ? 1 : 0));
  return `{${lines.map(([key, value]) => `${key}=${value}`).join(', ')}}`;
}

function print(ctx: NativeContext, shape: ValueShape, self: ApexObject): string {
  const lines = printedProperties(ctx, shape).map((p) => `${p}=${printed(ctx, read(self, p))}`);
  if (shape.output) lines.unshift(`buildVersion=${buildVersion(ctx, self).toFixed(1)}`);
  return `${shape.name}[${lines.join(', ')}]`;
}

export function valueMethods(shape: ValueShape): Record<string, NativeInstanceMethod> {
  return {
    equals: { params: ['Object'], returns: 'Boolean', impl: (ctx, self, [other]) => ({ t: 'Boolean', v: same(ctx, self, other ?? null) }) },
    hashCode: { params: [], returns: 'Integer', impl: (ctx, self) => ({ t: 'Integer', v: hash(ctx, self) }) },
    toString: { params: [], returns: 'String', impl: (ctx: NativeContext, self: Value) => string(print(ctx, shape, objectOf(self))) },
    clone: {
      params: [],
      returns: shape.name,
      impl: (ctx, self) => {
        const copy = ctx.newObject(objectOf(self).type, objectOf(self).native);
        for (const [property, value] of objectOf(self).fields) objectOf(copy).fields.set(property, value);
        return copy;
      },
    },
    ...(shape.output && { getBuildVersion: { params: [], returns: 'Double', impl: (ctx: NativeContext, self: Value) => double(buildVersion(ctx, objectOf(self))) } }),
  };
}

export function emptyOutputJson(ctx: NativeContext, self: ApexObject): JsonValue {
  if ([...self.fields.values()].some((value) => value !== null)) throw new NotImplementedError(`JSON of a ${self.type.name} with values`, ctx.loc);
  return { members: [] };
}

export function gapJson(ctx: NativeContext, self: ApexObject): JsonValue {
  throw new NotImplementedError(`JSON of a ${self.type.name}`, ctx.loc);
}
