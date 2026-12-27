// Checker: operands — what an operator refuses of the types beside it (cases compile/210-215, 220-226, 240, 246).

import type * as A from '@napex/apex-parser';
import { bareName, formatStatic, isNamed, named, numericRank, NUMERIC_RANK, UNKNOWN, type StaticType } from '../types/static-type.ts';
import type { Ctx, Checker } from '../checker.ts';
import { writeable } from './expressions.ts';
import { assignment } from './statements.ts';

const TEMPORALS: Record<string, { adds: string[]; refusal: string }> = {
  date: { adds: ['Integer', 'Long'], refusal: 'Date expressions must use Integer or Long' },
  time: { adds: ['Integer', 'Long'], refusal: 'Time expressions must use Integer or Long' },
  datetime: { adds: ['Integer', 'Decimal', 'Double'], refusal: 'Date/time expressions must use Integer or Double or Decimal' },
};

const NOT_NUMBERS = 'Arithmetic expressions must use numeric arguments';

export function walked<T>(ck: Checker, walk: () => T): [types: T, sound: boolean] {
  const before = ck.problems.length;
  const types = walk();
  return [types, ck.problems.length === before];
}

const refusedAsBoolean = (t: StaticType): boolean => t.kind !== 'unknown' && !isNamed(t, 'Boolean');

export function unaryExpr(ck: Checker, e: A.UnaryExpr, ctx: Ctx): StaticType {
  const [t, sound] = walked(ck, () => ck.expr(e.operand, ctx));
  if (e.op === '-') {
    if (!sound || t.kind === 'unknown' || numericRank(t) >= 0) return t;
    ck.report('Unary negation must use a numeric argument', e.loc);
    return UNKNOWN;
  }
  if (e.op !== '!') return t;
  return booleanResult(ck, e.loc, sound, refusedAsBoolean(t) ? '! operator can only be applied to boolean expressions' : undefined);
}

export function logicalExpr(ck: Checker, loc: A.Loc, sound: boolean, l: StaticType, r: StaticType): StaticType {
  return booleanResult(ck, loc, sound, logicalProblem(l, r));
}

function logicalProblem(l: StaticType, r: StaticType): string | undefined {
  if (l.kind === 'null' || r.kind === 'null') {
    if (l.kind === 'unknown' || r.kind === 'unknown') return undefined;
    return `Comparison arguments must be compatible types: ${formatStatic(l)}, ${formatStatic(r)}`;
  }
  return refusedAsBoolean(l) || refusedAsBoolean(r) ? 'Logical operator can only be applied to Boolean' : undefined;
}

function booleanResult(ck: Checker, loc: A.Loc, sound: boolean, problem: string | undefined): StaticType {
  if (sound && problem) ck.report(problem, loc);
  return sound && !problem ? named('Boolean') : UNKNOWN;
}

export function updateExpr(ck: Checker, e: A.UpdateExpr, ctx: Ctx): StaticType {
  if (e.target.kind === 'Literal' && e.target.type === 'Null') ck.report('Expression cannot be assigned', e.loc);
  const [t, sound] = walked(ck, () => {
    const t = ck.expr(e.target, ctx);
    if (e.target.kind === 'Dot') writeable(ck, ck.types.get(e.target.target), e.target.name, e.target.loc, ctx);
    return t;
  });
  if (!sound || t.kind === 'unknown' || numericRank(t) >= 0) return t;
  const refused = e.prefix ? `prefix ${e.op === '++' ? 'increment' : 'decrement'}` : 'postfix increment/decrement';
  ck.report(`Unary ${refused} can only be applied to numeric expressions: ${formatStatic(t)}`, { ...e.loc, line: e.opLine });
  return UNKNOWN;
}

export function arithmeticExpr(ck: Checker, loc: A.Loc, sound: boolean, op: A.ArithmeticOp, l: StaticType, r: StaticType): StaticType {
  const result = arithmetic(op, l, r);
  if (typeof result !== 'string') return result;
  if (sound) ck.report(result, loc);
  return UNKNOWN;
}

export function compoundAssign(ck: Checker, e: A.AssignExpr, op: A.ArithmeticOp, to: StaticType, ctx: Ctx): StaticType {
  const [from, sound] = walked(ck, () => ck.expr(e.value, ctx));
  const [result, fits] = walked(ck, () => arithmeticExpr(ck, e.loc, sound, op, to, from));
  if (!fits) return to;
  if (e.target.kind === 'Dot') writeable(ck, ck.types.get(e.target.target), e.target.name, e.target.loc, ctx);
  assignment(ck, result, to, e.loc);
  return to;
}

function arithmetic(op: A.ArithmeticOp, l: StaticType, r: StaticType): StaticType | string {
  if (l.kind === 'void' || r.kind === 'void') return 'Arithmetic expressions are not allowed on void types';
  if (op === '+' && (isNamed(l, 'String') || isNamed(r, 'String'))) return named('String');
  if (l.kind === 'unknown' || r.kind === 'unknown') return UNKNOWN;
  const temporal = l.kind === 'named' && !l.user ? TEMPORALS[bareName(l).toLowerCase()] : undefined;
  if (temporal && (op === '+' || op === '-') && !isNamed(r, 'String')) {
    return r.kind === 'named' && !r.user && temporal.adds.includes(r.name) ? l : temporal.refusal;
  }
  const a = numericRank(l);
  const b = numericRank(r);
  if (a < 0 || b < 0) return NOT_NUMBERS;
  const decimalBesideDouble = Math.min(a, b) >= 2 && a !== b;
  return named(decimalBesideDouble ? 'Decimal' : NUMERIC_RANK[Math.max(a, b)]!);
}
