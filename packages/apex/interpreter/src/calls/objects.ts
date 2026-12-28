// Interpreter: objects — readying a class (static initialization), enums, objects of native classes, deep copy, user fields.

import type { Run } from '../run/run.ts';
import type * as A from '@napex/apex-parser';
import { ApexException, NotImplementedError, NotSerializableError, denotedType, formatType, ref, sobjectTypeName, type ApexObject, type UserField, type UserMethod, type Value, enumConstant } from '@napex/apex-model';
import type { NativeClass } from '../program/registry.ts';
import { isStatic, type UserClass } from '@napex/apex-type-checker';
import { typeOf } from '../operators/literals.ts';
import { convert } from '../types/convert.ts';
import { lineage, nativeBase, nativeClassOfObject, classOf, asUserObject } from '../program/classes.ts';
import { storageKey } from '../program/names.ts';
import { readProperty, writeProperty, enumValues, ready } from './members.ts';
import { invoke } from './frames.ts';
import { apexType } from '../types/typing.ts';
import { callMethod } from './calls.ts';
import { stubCopy, stubProviderOf } from './stubs.ts';
import { newNative } from './native-objects.ts';
import { members } from '../program/declarations.ts';

export function enumStatic(rt: Run, cls: UserClass, name: string, args: Value[], loc: A.Loc): Value {
  return constantsStatic(rt, cls.name, enumValues(rt, cls), name, args, loc);
}

export function nativeEnumStatic(rt: Run, native: NativeClass, constants: readonly ApexObject[], name: string, args: Value[], loc: A.Loc): Value {
  return constantsStatic(rt, native.name, constants, name, args, loc, native.nullNamesNoConstant);
}

function constantsStatic(rt: Run, type: string, constants: readonly ApexObject[], name: string, args: Value[], loc: A.Loc, takesNull?: boolean): Value {
  const key = name.toLowerCase();
  if (key === 'values' && !args.length) {
    const list = newNative(rt, { name: 'List', args: [{ name: type, args: [] }] }, [], loc);
    for (const c of constants) callMethod(rt, list, 'add', [ref(c)], loc);
    return list;
  }
  if (key === 'valueof' && args.length === 1 && (args[0]?.t === 'String' || (args[0] === null && takesNull))) {
    const wanted = args[0]?.v ?? 'null';
    const found = args[0] && constants.find((c) => enumConstant(c)!.name.toLowerCase() === wanted.toLowerCase());
    if (!found) throw new ApexException('System.NoSuchElementException', `No enum value found called ${wanted}`);
    return ref(found);
  }
  throw new NotImplementedError(`${type}.${name}(${args.map(typeOf).join(', ')})`, loc);
}

export function copy(rt: Run, v: Value, cached = false, seen = new Map<ApexObject, ApexObject>()): Value {
  if (v?.t !== 'Ref') return v;
  const obj = v.v;
  if (enumConstant(obj) || denotedType(obj) || sobjectTypeName(obj)) return v;
  const done = seen.get(obj);
  if (done) return ref(done);
  refuseUnserializable(rt, obj);
  const out: ApexObject = { type: obj.type, fields: new Map() };
  const cls = classOf(rt.program, obj);
  if (cls) asUserObject(rt.program, cls, out);
  seen.set(obj, out);
  const dropped = transientKeys(rt, obj);
  for (const [k, x] of obj.fields) out.fields.set(k, dropped.has(k) ? null : copy(rt, x, cached, seen));
  const stub = stubCopy(obj, (x) => copy(rt, x, cached, seen));
  if (stub) out.native = stub;
  else if (obj.native !== undefined) {
    const native = cls ? nativeBase(rt.program, cls) : nativeClassOfObject(rt.program, obj);
    const lineageOfNative = rt.program.natives.lineage(native ?? undefined);
    if (cached && lineageOfNative.includes(rt.program.natives.findClass('Exception')!)) throw new NotImplementedError('an exception carried in Platform Cache to the next transaction', rt.here);
    const hook = lineageOfNative.find((c) => c.copy)?.copy;
    if (!hook) throw new NotImplementedError(`a copy of a ${formatType(obj.type)} for an async job`, rt.here);
    out.native = hook(rt.context(rt.here), obj, (x) => copy(rt, x, cached, seen));
  }
  return ref(out);
}

function transientKeys(rt: Run, obj: ApexObject): Set<string> {
  const cls = classOf(rt.program, obj);
  const keys = new Set<string>();
  for (const c of cls ? lineage(rt.program, cls) : []) {
    for (const m of members(c.decl)) {
      if (!isStatic(m) && m.modifiers.some((x) => x.toLowerCase() === 'transient')) keys.add(storageKey({ owner: c, decl: m }, obj.type.name));
    }
  }
  return keys;
}

function refuseUnserializable(rt: Run, obj: ApexObject): void {
  const named = (type: ApexObject['type']) => rt.program.natives.findClass(type.name);
  const qualified = (cls: NativeClass) => `${cls.namespace}.${cls.name}`;
  const own = named(obj.type);
  if (typeof own?.notSerializable === 'object') throw new NotSerializableError(qualified(own), rt.here);
  const kind = own?.name;
  if (kind !== 'List' && kind !== 'Set' && kind !== 'Map') return;
  const holdsResults = (type: ApexObject['type']): boolean => !!named(type)?.notSerializable || type.args.some(holdsResults);
  if (!obj.type.args.some(holdsResults)) return;
  const element = named(obj.type.args[obj.type.args.length - 1]!);
  const refused = typeof element?.notSerializable === 'object' ? element : undefined;
  if (kind === 'List' && refused) throw new NotSerializableError(`com/salesforce/api/fast/List$$lcom/salesforce/api/${refused.namespace}/${refused.name}$$r`, rt.here);
  const names = obj.type.args.map((a) => {
    const cls = named(a);
    return cls?.notSerializable ? qualified(cls) : (cls?.name ?? a.name);
  });
  const spelled = `${kind}<${names.join(',')}>`;
  const keyedByString = kind === 'Set' || named(obj.type.args[0]!)?.name === 'String';
  if (typeof refused?.notSerializable === 'object' && refused.notSerializable.inSetsAndMaps && keyedByString) throw new NotSerializableError(spelled, rt.here);
  throw new NotImplementedError(`a copy of a ${spelled} for an async job`, rt.here);
}

export function userMethods(rt: Run, obj: ApexObject, name: string): UserMethod[] | null {
  const cls = classOf(rt.program, obj);
  if (!cls) return null;
  return lineage(rt.program, cls).flatMap((c) =>
    (c.methods.get(name.toLowerCase()) ?? []).map((m) => {
      const modifiers = m.modifiers.map((x) => x.toLowerCase());
      const self = modifiers.includes('static') ? undefined : obj;
      return {
        parameters: m.params.length,
        access: (['global', 'public', 'protected'] as const).find((a) => modifiers.includes(a)) ?? 'private',
        inherited: c !== cls,
        stubbed: stubProviderOf(obj) !== undefined,
        call: () => {
          ready(rt, c);
          return rt.throughPlatform(() => invoke(rt, m, [], c, self));
        },
      };
    }),
  );
}

export function userFields(rt: Run, obj: ApexObject): UserField[] | null {
  const cls = classOf(rt.program, obj);
  if (!cls) return null;
  const out: UserField[] = [];
  for (const c of [...lineage(rt.program, cls)].reverse()) {
    for (const m of members(c.decl)) {
      if (isStatic(m)) continue;
      const key = storageKey({ owner: c, decl: m }, obj.type.name);
      const type = apexType(rt.program, m.type, c);
      out.push({
        name: m.name,
        declaredBy: c.name,
        type,
        transient: m.modifiers.some((x) => x.toLowerCase() === 'transient'),
        global: m.modifiers.some((x) => x.toLowerCase() === 'global'),
        ...(m.annotations.some((a) => a.name.toLowerCase() === 'auraenabled') && { auraEnabled: true as const }),
        ...(m.kind === 'Property' && { property: true as const }),
        get: () => (m.kind === 'Property' ? readProperty(rt, m, c, obj, true) : (obj.fields.get(key) ?? null)),
        set: (v) => {
          if (m.kind !== 'Property') obj.fields.set(key, convert(rt.program, v, formatType(type)));
          else if (m.setter) writeProperty(rt, m, c, obj, convert(rt.program, v, formatType(type)), true);
        },
      });
    }
  }
  return out;
}
