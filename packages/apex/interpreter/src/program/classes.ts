// Interpreter: classes — looking a class up by name, its superclasses, native base and the types its objects have; each worked out once per world.

import type * as A from '@napex/apex-parser';
import { NotImplementedError, sobjectOf, type ApexObject, type ApexType, type SObjectDescribe, type SObjectLookup, type SourceLoc, type Value } from '@napex/apex-model';
import { PRIMITIVES, namespaceOf, type Named, type UserClass } from '@napex/apex-type-checker';
import type { NativeClass } from './registry.ts';
import { infoIn } from './world.ts';
import { Program } from './program.ts';

export function lookupClass(program: Program, name: string, from: UserClass | undefined): UserClass | undefined {
  if (!from) {
    const key = name.toLowerCase();
    const loaded = program.world.scriptClasses.get(key) ?? program.classes.get(key);
    if (loaded || !program.later) return loaded;
    program.later.classNamed(key);
    return program.classes.get(key);
  }
  const known = program.world.info(from).lookups;
  let found = known.get(name);
  if (found === undefined) known.set(name, (found = program.world.table.lookup(name, from) ?? null));
  return found ?? undefined;
}

export function lineage(program: Program, cls: UserClass): readonly UserClass[] {
  const info = program.world.info(cls);
  if (info.lineage) return info.lineage;
  const { table } = program.world;
  const out = table.lineage(cls);
  const top = out.at(-1)!;
  if (top.decl.extends && table.superOf(top)) throw new NotImplementedError(`cyclic inheritance through ${top.name}`, top.decl.loc);
  if (top.decl.extends && !program.natives.findClass(top.decl.extends.name)) throw new NotImplementedError(`superclass ${top.decl.extends.name} of ${top.name}`, top.decl.extends.loc);
  return (info.lineage = out);
}

export const superOf = (program: Program, cls: UserClass): UserClass | undefined => lineage(program, cls)[1];

export function nativeBase(program: Program, cls: UserClass): NativeClass | undefined {
  const info = program.world.info(cls);
  if (info.nativeBase === undefined) {
    lineage(program, cls);
    const ext = program.world.table.foreignBase(cls);
    const native = ext ? program.natives.findClass(ext.name) : undefined;
    if (ext && !native?.extensible) throw new NotImplementedError(`extending native class ${ext.name}`, ext.loc);
    info.nativeBase = native ?? null;
  }
  return info.nativeBase ?? undefined;
}

export function isException(program: Program, cls: UserClass): boolean {
  return program.natives.lineage(nativeBase(program, cls)).some((n) => n.name === 'Exception');
}

export function nativeClassOf(program: Program, v: Exclude<Value, null>): NativeClass | undefined {
  if (v.t !== 'Ref') return program.natives.findClass(v.t);
  const cls = classOf(program, v.v);
  return cls ? nativeBase(program, cls) : nativeClassOfObject(program, v.v);
}

export function nativeClassOfObject(program: Program, obj: ApexObject): NativeClass | undefined {
  return program.natives.findClass(sobjectOf(obj) ? 'SObject' : obj.type.name);
}

export function typeNames(program: Program, cls: UserClass): ReadonlySet<string> {
  const info = program.world.info(cls);
  if (info.typeNames) return info.typeNames;
  const names = new Set<string>(['object', ...program.natives.typeNames(nativeBase(program, cls))]);
  for (const c of [...lineage(program, cls), ...program.world.table.interfaces(cls)]) {
    names.add(c.name.toLowerCase());
    for (const i of c.decl.implements) {
      if (lookupClass(program, i.name, c.outer ?? c)) continue;
      const native = program.natives.findClass(i.name);
      if (!native) throw new NotImplementedError(`interface ${i.name} of ${c.name}`, i.loc);
      for (const n of program.natives.typeNames(native)) names.add(n);
    }
  }
  return (info.typeNames = names);
}

export function classOf(program: Program, obj: ApexObject): UserClass | undefined {
  return obj.user === undefined ? undefined : infoIn(program.world, obj)?.cls;
}

export function enumName(program: Program, constant: ApexObject, loc: SourceLoc): string {
  const cls = classOf(program, constant);
  if (!cls) return platformEnumName(program, constant.type.name, loc);
  const name = cls.name.replaceAll('.', '$');
  if (program.world.scriptClasses.get(name.toLowerCase()) === cls) return `anon$${name}`;
  const namespace = namespaceOf(cls);
  return namespace ? `${namespace}/${name}` : name;
}

const PLAIN_NAMES = new Set([...Object.keys(PRIMITIVES), 'id', 'list', 'set', 'map']);

export function hasPlainName(program: Program, type: ApexType): boolean {
  if (!type.args.every((arg) => hasPlainName(program, arg))) return false;
  if (PLAIN_NAMES.has(type.name.toLowerCase())) return true;
  const cls = lookupClass(program, type.name, undefined);
  return cls ? !namespaceOf(cls) : !program.natives.findClass(type.name) && sobjectType(program, type.name) !== undefined;
}

function platformEnumName(program: Program, type: string, loc: SourceLoc): string {
  const namespace = program.natives.findClass(type)?.namespace;
  if (namespace) return `${namespace}/${type.startsWith(`${namespace}.`) ? type.slice(namespace.length + 1) : type}`;
  if (!type.includes('.')) throw new NotImplementedError(`hashCode of the enum ${type}`, loc);
  return type.replace('.', '/');
}

export const madeFromSource = (obj: ApexObject): boolean => obj.user !== undefined;

export function asUserObject(program: Program, cls: UserClass, obj: ApexObject): ApexObject {
  obj.user = program.world.info(cls);
  return obj;
}

export function sobjectType(program: Program, name: string, opts?: SObjectLookup): SObjectDescribe | undefined {
  return program.schema?.sobject(/^schema\./i.test(name) ? name.slice('schema.'.length) : name, opts);
}

export function typeOfRef(program: Program, ref: A.TypeRef, owner: UserClass | undefined): Named {
  const key = ref.name.toLowerCase().replace(/^system\./, '');
  const platform = PRIMITIVES[key] ?? (key === 'object' ? 'Object' : undefined);
  if (platform) return { kind: 'named', name: platform, args: [] };
  const user = lookupClass(program, ref.name, owner);
  if (user) return { kind: 'named', name: user.name, args: [], user };
  const args = ref.args.map((a) => typeOfRef(program, a, owner));
  const native = program.natives.findClass(ref.name);
  if (native) return { kind: 'named', name: native.name, args };
  const sobject = sobjectType(program, ref.name);
  return sobject ? { kind: 'named', name: sobject.name, args, sobject } : { kind: 'named', name: ref.name, args };
}
