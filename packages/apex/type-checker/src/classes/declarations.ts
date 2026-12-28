// Checker: declarations — classes, methods, overrides, interfaces, super constructors.

import type * as A from '@napex/apex-parser';
import { isStatic, type UserClass } from './classes.ts';
import { VOID, formatStatic, isNamed, sameStatic, type StaticType } from '../types/static-type.ts';
import { Scope, type Ctx, Checker, signature, typeRefText, hasUnknown } from '../checker.ts';
import { block, initialValue } from '../walk/statements.ts';
import { sobjectDescribe } from '../database/soql.ts';
import { erasedArguments, isWrittenWithRefusedSystem, refuseSystemName } from '../types/typing.ts';
import { refuseReservedMembers } from './reserved-names.ts';
import { DECLARATION, rankOf } from './problem-order.ts';

export function checkClass(ck: Checker, cls: UserClass, topLevel: boolean, inScript: boolean) {
  const d = cls.decl;
  ck.rankFrom(rankOf('rest', cls));
  refuseReservedMembers(ck, d, rankOf('value', cls));
  if (inScript && d.typeKind === 'class' && d.modifiers.includes('virtual')) ck.report('classes are by default virtual', d.loc);
  if (!topLevel && d.typeKind === 'class') {
    for (const f of d.fields) if (isStatic(f)) ck.report('static can only be used on fields of a top level type', f.loc, DECLARATION);
    for (const m of d.methods) if (isStatic(m)) ck.report('static can only be used on methods of a top level type', m.loc, DECLARATION);
  }
  if (!topLevel) checkBatchableTopLevel(ck, cls);
  if (d.typeKind === 'class') {
    checkExceptionName(ck, cls);
    checkRedeclaredExceptionConstructors(ck, cls);
    ck.ranked(DECLARATION, () => {
      checkDuplicates(ck, cls);
      checkOverrides(ck, cls);
      checkExceptionOverrides(ck, cls);
      checkInterfaces(ck, cls);
    });
    checkSuperConstructor(ck, cls);
  }
  for (const f of [...d.fields, ...d.properties]) refuseSystemName(ck, f.type);
  for (const m of d.methods) if (m.returnType) refuseSystemName(ck, m.returnType);
  ck.ranked(rankOf('accessor', cls), () => checkAccessors(ck, cls));
  for (const init of d.initializers) {
    const ctx: Ctx = { owner: cls, instance: !init.static, scope: new Scope(null), scriptBody: false, returns: init.static ? VOID : 'initializer' };
    ck.ranked(rankOf(init.static ? 'rest' : 'value', cls), () => {
      if (init.kind === 'InitBlock') block(ck, init.body, ctx);
      else initialValue(ck, init.value, ck.resolveRef(cls.fields.get(init.name.toLowerCase())!.type, cls), init.loc, { ...ctx, initializing: init.loc });
    });
  }
  for (const c of d.constructors) {
    const scope = new Scope(null);
    for (const p of c.params) scope.declare(p.name, ck.resolveRef(p.type, cls));
    block(ck, c.body, { owner: cls, instance: true, scope, scriptBody: false, returns: 'constructor' });
  }
  for (const m of d.methods) checkMethod(ck, m, cls);
  for (const nested of cls.inner.values()) checkClass(ck, nested, false, false);
}

function checkAccessors(ck: Checker, cls: UserClass) {
  for (const p of cls.decl.properties) {
    const ctx = (returns: StaticType): Ctx => ({ owner: cls, instance: !isStatic(p), scope: new Scope(null), scriptBody: false, returns });
    if (p.getter?.body) block(ck, p.getter.body, ctx(ck.resolveRef(p.type, cls)));
    if (p.setter?.body) {
      const c = ctx(VOID);
      c.scope.declare('value', ck.resolveRef(p.type, cls));
      block(ck, p.setter.body, c);
    }
  }
}

type Declared = { name: string; returns?: A.TypeRef | null; params: A.Param[]; loc: A.Loc };

function checkDuplicates(ck: Checker, cls: UserClass) {
  if (cls.stub) return;
  const declared: Declared[] = [...cls.decl.constructors.map((c) => ({ name: '<init>', params: c.params, loc: c.loc })), ...cls.decl.methods.map((m) => ({ name: m.name, returns: m.returnType, params: m.params, loc: m.loc }))];
  const alike = new Map<string, Declared[]>();
  for (const d of declared) {
    const key = `${d.name.toLowerCase()}/${d.params.length}`;
    alike.set(key, [...(alike.get(key) ?? []), d]);
  }
  const shown = (ref: A.TypeRef, seenAs: (t: StaticType) => StaticType = (t) => t): string => {
    const t = ck.resolveRef(ref, cls);
    return hasUnknown(t) ? typeRefText(ref) : formatStatic(seenAs(t));
  };
  for (const group of alike.values()) {
    if (group.length < 2) continue;
    const seen = new Set<string>();
    for (const d of group) {
      const key = d.params.map((p) => shown(p.type, erasedArguments)).join().toLowerCase();
      if (seen.has(key)) ck.report(`Method already defined: ${d.name} ${d.returns ? shown(d.returns) : 'void'} ${cls.name}.${d.name}(${d.params.map((p) => shown(p.type)).join(', ')}) from the type ${cls.name}`, d.loc);
      seen.add(key);
    }
  }
}

export const EXCEPTION_CONSTRUCTORS: readonly (readonly string[])[] = [[], ['String'], ['Exception'], ['String', 'Exception']];

export function exceptionBase(ck: Checker, cls: UserClass) {
  const foreign = ck.table.foreignBase(cls);
  let base = foreign && ck.natives.findClass(foreign.name);
  while (base && base.name !== 'Exception') base = base.superclass ? ck.natives.findClass(base.superclass) : undefined;
  return base;
}

export const inheritsExceptionConstructors = (ck: Checker, cls: UserClass): boolean => !cls.stub && !!exceptionBase(ck, cls);

function checkRedeclaredExceptionConstructors(ck: Checker, cls: UserClass) {
  if (!inheritsExceptionConstructors(ck, cls)) return;
  for (const c of cls.decl.constructors) {
    const types = c.params.map((p) => ck.resolveRef(p.type, cls));
    const taken = EXCEPTION_CONSTRUCTORS.find((sig) => sig.length === types.length && sig.every((name, i) => !(types[i]!.kind === 'named' && types[i]!.user) && isNamed(types[i]!, name)));
    if (taken) ck.report(`System exception constructor already defined: void <init>(${taken.join(', ')})`, c.loc);
  }
}

function checkExceptionName(ck: Checker, cls: UserClass) {
  const foreign = ck.table.foreignBase(cls);
  if (foreign && !ck.natives.findClass(foreign.name)) return;
  const base = exceptionBase(ck, cls);
  const named = /exception$/i.test(cls.name);
  if (named && !base) ck.report(`Exception class must extend another Exception class: ${cls.name}`, cls.decl.loc);
  if (!named && base) ck.report(`Classes extending Exception must have a name ending in Exception: ${cls.name}`, cls.decl.loc);
}

function checkBatchableTopLevel(ck: Checker, cls: UserClass) {
  for (const i of cls.decl.implements) {
    if (ck.natives.findClass(i.name)?.name === 'Batchable') ck.report(`Only top-level classes can implement ${typeRefText(i)}`, i.loc);
  }
}

export function checkMethod(ck: Checker, m: A.MethodDecl, owner: UserClass | undefined) {
  if (!m.body) return;
  const scope = new Scope(null);
  for (const p of m.params) scope.declare(p.name, ck.resolveRef(p.type, owner));
  const returns = m.returnType ? ck.resolveRef(m.returnType, owner) : VOID;
  block(ck, m.body, { owner, instance: !!owner && !isStatic(m), scope, scriptBody: false, returns });
}

function checkOverrides(ck: Checker, cls: UserClass) {
  const parent = ck.table.superOf(cls);
  if (!parent) return;
  for (const m of cls.decl.methods) {
    if (isStatic(m) || m.modifiers.includes('override')) continue;
    const overridden = ck.table
      .lineage(parent)
      .flatMap((s) => (s.methods.get(m.name.toLowerCase()) ?? []).map((sm) => ({ sm, s })))
      .find(
        ({ sm, s }) =>
          !sm.modifiers.includes('private') &&
          !(sm.modifiers.includes('abstract') && !['public', 'protected', 'global'].some((k) => sm.modifiers.includes(k))) &&
          ['virtual', 'abstract', 'override'].some((k) => sm.modifiers.includes(k)) &&
          sameParams(ck, m, cls, sm, s),
      );
    if (overridden) ck.report(`Method must use the override keyword: ${signature(m, cls.name)}`, m.loc);
  }
}

function checkExceptionOverrides(ck: Checker, cls: UserClass) {
  const exception = exceptionBase(ck, cls);
  if (!exception) return;
  const parent = ck.table.superOf(cls);
  for (const m of cls.decl.methods) {
    const key = m.name.toLowerCase();
    const declared = exception.instance.get(key);
    if (isStatic(m) || !declared) continue;
    const overrides = m.modifiers.includes('override');
    const miswritten = m.params.some((p) => isWrittenWithRefusedSystem(p.type));
    const params = m.params.map((p) => (miswritten ? p.type.name.replace(/^system\./i, '') : ck.resolveRef(p.type, cls)));
    const inherited = declared.find((s) => s.params.length === params.length && s.params.every((name, i) => sameWritten(params[i]!, name)));
    if (!inherited) continue;
    if (parent && ck.table.lineage(parent).some((s) => (s.methods.get(key) ?? []).some((sm) => sameParams(ck, m, cls, sm, s)))) continue;
    const toString = key === 'tostring';
    const notOverriding = () => ck.report(`@Override specified for non-overriding method: ${signature(m, cls.name)}`, m.loc);
    if (key === 'gettypename') ck.report(`Method already defined: ${m.name} ${inherited.returns} ${cls.name}.${m.name}() from the type ${cls.name}`, { ...m.loc, line: null as unknown as number });
    else if (!overrides) {
      if (!toString) ck.report(`Method must use the override keyword: ${signature(m, cls.name)}`, m.loc);
    } else if (!(toString ? ['public', 'protected', 'global'] : ['public', 'global']).some((k) => m.modifiers.includes(k))) {
      ck.report(toString ? 'override methods require at least one of the following global, public, protected' : `Cannot reduce the visibility of method: ${signature(m, cls.name)}`, m.loc);
    } else if (miswritten) notOverriding();
    else {
      if (m.returnType && isWrittenWithRefusedSystem(m.returnType)) refuseSystemName(ck, m.returnType);
      const returns = m.returnType ? ck.resolveRef(m.returnType, cls) : VOID;
      if (sameWritten(returns, inherited.returns) || (m.returnType && isWrittenWithRefusedSystem(m.returnType))) continue;
      if (toString) notOverriding();
      else ck.report(`Method return types clash: ${formatStatic(returns)} vs ${inherited.returns} from the type ${cls.name}`, m.loc);
    }
  }
}

const sameWritten = (type: StaticType | string, name: string): boolean =>
  typeof type === 'string' ? type.toLowerCase() === name.toLowerCase() : type.kind === 'void' ? name === 'void' : type.kind === 'named' && !type.user && type.name.replace(/^system\./i, '').toLowerCase() === name.toLowerCase();

function checkInterfaces(ck: Checker, cls: UserClass) {
  if (cls.decl.modifiers.includes('abstract') || ck.table.foreignBase(cls)) return;
  const lineage = ck.table.lineage(cls);
  for (const iface of ck.table.interfaces(cls)) {
    for (const m of iface.decl.methods) {
      const done = lineage.some((c) => (c.methods.get(m.name.toLowerCase()) ?? []).some((cm) => implementsParams(ck, cm, c, m, iface)));
      if (!done) ck.report(`Class ${cls.name} must implement the method: ${qualifiedSignature(ck, m, iface)}`, cls.decl.loc);
    }
  }
}

function implementsParams(ck: Checker, impl: A.MethodDecl, implOwner: UserClass, decl: A.MethodDecl, declOwner: UserClass): boolean {
  if (impl.params.length !== decl.params.length) return false;
  return impl.params.every((p, i) => {
    const q = decl.params[i]!;
    const have = ck.resolveRef(p.type, implOwner);
    const want = ck.resolveRef(q.type, declOwner);
    return hasUnknown(have) || hasUnknown(want) ? typeRefText(p.type).toLowerCase() === typeRefText(q.type).toLowerCase() : accepts(ck, have, want, false);
  });
}

function accepts(ck: Checker, have: StaticType, want: StaticType, narrowerOk: boolean): boolean {
  if (sameStatic(have, want) || isNamed(have, 'Object')) return true;
  if (have.kind !== 'named' || want.kind !== 'named' || have.user || want.user) return false;
  const objectType = (t: StaticType) => t.kind === 'named' && !t.user && !!sobjectDescribe(ck, t.name);
  if (isNamed(have, 'SObject') && objectType(want)) return true;
  if (narrowerOk && isNamed(want, 'SObject') && objectType(have)) return true;
  const isList = have.name.toLowerCase() === 'list';
  return have.name === want.name && have.args.length === want.args.length && have.args.every((a, i) => accepts(ck, a, want.args[i]!, isList));
}

function qualifiedSignature(ck: Checker, m: A.MethodDecl, iface: UserClass): string {
  const ref = (t: A.TypeRef): string => {
    const native = ck.natives.findClass(t.name);
    const name = native?.namespace === 'Schema' ? `Schema.${native.name}` : t.name;
    return t.args.length ? `${name}<${t.args.map(ref).join(',')}>` : name;
  };
  return `${m.returnType ? ref(m.returnType) : 'void'} ${iface.name}.${m.name}(${m.params.map((p) => ref(p.type)).join(', ')})`;
}

function checkSuperConstructor(ck: Checker, cls: UserClass) {
  const parent = ck.table.superOf(cls);
  const ctors = parent?.decl.constructors ?? [];
  if (!parent || inheritsExceptionConstructors(ck, cls) || !ctors.length || ctors.some((c) => !c.params.length)) return;
  const message = `No default constructor available in super type: ${parent.name}`;
  if (!cls.decl.constructors.length) ck.report(message, cls.decl.loc);
  for (const c of cls.decl.constructors) {
    const first = c.body.stmts[0];
    if (!(first?.kind === 'ExprStmt' && first.expr.kind === 'CtorCall')) ck.report(message, c.loc);
  }
}

export function sameParams(ck: Checker, a: { params: A.Param[] }, aOwner: UserClass, b: { params: A.Param[] }, bOwner: UserClass): boolean {
  if (a.params.length !== b.params.length) return false;
  return a.params.every((p, i) => {
    const q = b.params[i]!;
    const x = ck.resolveRef(p.type, aOwner);
    const y = ck.resolveRef(q.type, bOwner);
    return hasUnknown(x) || hasUnknown(y) ? typeRefText(p.type).toLowerCase() === typeRefText(q.type).toLowerCase() : sameStatic(x, y);
  });
}
