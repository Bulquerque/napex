// Checker: initializers — whether the org refuses a value between the braces of a List, Set, Map or array: stricter than an assignment, and a query is typed by what the collection holds (cases compile/230-239, 244).

import type * as A from '@napex/apex-parser';
import { hasUnknown, type Checker } from '../checker.ts';
import { exceptionBase } from '../classes/declarations.ts';
import type { UserClass } from '../classes/classes.ts';
import { isAggregateQuery, isCountQuery, sobjectDescribe } from '../database/soql.ts';
import { besideNull, declaredByUser, knowsEveryParent, refusedType } from '../types/narrowing.ts';
import { fullNativeName, genericFits, platformEnum } from '../types/typing.ts';
import { UNKNOWN, bareName, formatStatic, isCollectionOrMap, isNamed, isPrimitive, isScalar, named, sameStatic, sobjectType, type Named, type StaticType } from '../types/static-type.ts';

type Kind = 'object' | 'scalar' | 'enum' | 'sobject' | 'collection' | 'exception' | 'user' | 'platform' | 'native';

function kindOfValue(ck: Checker, t: Named): Kind | undefined {
  if (t.user) return 'user';
  if (t.sobject || isNamed(t, 'SObject')) return 'sobject';
  if (isNamed(t, 'Object')) return 'object';
  if (t.args.length) return isCollectionOrMap(t) ? 'collection' : /^(iterable|iterator|comparator)$/i.test(bareName(t)) ? 'native' : undefined;
  if (platformEnum(ck, t)) return 'enum';
  const { name } = t;
  if (isScalar(t) || isPrimitive(t)) return 'scalar';
  const native = ck.natives.findClass(name);
  if (native && /^(Schema\.|System\.Type$)/.test(fullNativeName(native))) return 'platform';
  if (!native) return undefined;
  return ck.natives.lineage(native).some((c) => c.name === 'Exception') ? 'exception' : 'native';
}

function mayImplement(ck: Checker, cls: UserClass, to: Named): boolean {
  if (ck.table.foreignBase(cls)) return true;
  return [...ck.table.lineage(cls), ...ck.table.interfaces(cls)].some((c) =>
    c.decl.implements.some((i) => {
      if (ck.table.lookup(i.name, c.outer ?? c)) return false;
      const native = ck.natives.findClass(i.name);
      return !native || native === ck.natives.findClass(to.name);
    }),
  );
}

function refusedNative(ck: Checker, from: Named, to: Named): boolean {
  const wanted = ck.natives.findClass(to.name);
  if (from.args.length && to.args.length && bareName(from) === bareName(to)) return genericFits(ck, from, to) === false;
  if (bareName(from) === 'Iterator' && bareName(to) === 'Iterable') return true;
  return !!wanted?.constructors?.length && !ck.natives.lineage(ck.natives.findClass(from.name)).includes(wanted);
}

function refusedKind(ck: Checker, from: Named, to: Named): boolean {
  if (isNamed(to, 'Object') || sameStatic(from, to)) return false;
  const [source, target] = [kindOfValue(ck, from), kindOfValue(ck, to)];
  if (source === 'collection' && (target === 'collection' || isNamed(to, 'Iterable'))) return refusedCollection(ck, from, to);
  if (!source || !target) return false;
  if (source === 'user') {
    if (target === 'native') return from.user!.decl.typeKind !== 'interface' && !mayImplement(ck, from.user!, to);
    if (target === 'exception') return !exceptionBase(ck, from.user!);
    if (target === 'user') return !ck.table.isSubtype(from.user!, to.user!) && (knowsEveryParent(ck, from.user!) || (!!exceptionBase(ck, from.user!) && ck.table.interfacesKnown(from.user!)));
    return true;
  }
  if (source !== target) return true;
  if (source === 'native') return refusedNative(ck, from, to);
  if (source === 'sobject') return !!to.sobject && from.sobject?.name !== to.sobject.name;
  return source === 'enum' && from.name !== to.name;
}

function refusedCollection(ck: Checker, from: Named, to: Named): boolean {
  if (genericFits(ck, from, to) === false) return true;
  const [held, wanted] = [from.args, to.args];
  if (held.length !== 1 || wanted.length !== 1) return false;
  const [a, b] = [held[0]!, wanted[0]!];
  if (a.kind !== 'named' || b.kind !== 'named') return false;
  return a.args.length || b.args.length || (!isNamed(a, 'Object') && kindOfValue(ck, a) !== kindOfValue(ck, b)) ? refusedKind(ck, a, b) : false;
}

function holdsLooseType(t: Named): boolean {
  return isNamed(t, 'Object') || (isNamed(t, 'SObject') && !t.sobject) || t.args.some((a) => a.kind === 'named' && holdsLooseType(a));
}

const WRITTEN = new Set<A.Expr['kind']>(['Cast', 'Literal', 'Binary', 'Unary']);

function queryType(ck: Checker, query: A.SoqlQuery, element: Named): StaticType {
  if (isCountQuery(query)) return named('Integer');
  const from = isAggregateQuery(query) ? named('AggregateResult') : sobjectDescribe(ck, query.from);
  if (!from) return UNKNOWN;
  const record = 'kind' in from ? from : sobjectType(from);
  const takesRecord = isNamed(element, 'Object') || isNamed(element, 'SObject') || sameStatic(record, element);
  return takesRecord ? element : named('List', [record]);
}

const takesRecords = (from: Named, to: Named): boolean => {
  const [records, wanted] = [from.args[0], isNamed(to, 'List') ? to.args[0] : undefined];
  return !!records && !!wanted && (isNamed(wanted, 'SObject') || isNamed(wanted, 'Object') || sameStatic(records, wanted));
};

function refusedQuery(ck: Checker, query: A.SoqlQuery, to: Named): StaticType | undefined {
  const from = queryType(ck, query, to);
  if (from.kind !== 'named' || from === to || isNamed(to, 'Object')) return undefined;
  if (isNamed(from, 'Integer')) return ck.assignable(from, to) === 'no' || refusedKind(ck, from, to) ? from : undefined;
  if (isNamed(to, 'List')) return takesRecords(from, to) ? undefined : from;
  return refusedKind(ck, from, to) ? from : undefined;
}

export function firstValueName(ck: Checker, t: StaticType): string {
  if (t.kind === 'named' && !t.args.length && ['platform', 'native'].includes(kindOfValue(ck, t)!)) {
    const native = ck.natives.findClass(t.name);
    if (native) return fullNativeName(native);
  }
  return formatStatic(t);
}

export function refusedFirstValue(ck: Checker, value: A.Expr, type: StaticType, to: StaticType): StaticType | undefined {
  if (to.kind !== 'named' || hasUnknown(to)) return undefined;
  if (value.kind === 'Soql') return refusedQuery(ck, value.query, to);
  const refused = refusedType(ck, value, type, to);
  if (refused) return refused;
  const [held, from] = besideNull(ck, value, type);
  if (from.kind !== 'named' || hasUnknown(from)) return undefined;
  const guessed = holdsLooseType(from) || [from, to].some((t) => kindOfValue(ck, t) === 'native');
  if (guessed && !WRITTEN.has(held.kind) && !declaredByUser(ck, held)) return undefined;
  return refusedKind(ck, from, to) ? from : undefined;
}
