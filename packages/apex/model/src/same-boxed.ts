import { enumConstant } from './enum-constant.ts';
import { validId18 } from './ids.ts';
import { sameSecond } from './temporal.ts';
import type { Value } from './values.ts';

export function sameBoxed(a: Value, b: Value): boolean | undefined {
  if (a?.t === 'String' && b?.t === 'String') return sameIdText(a.v, b.v);
  if (a?.t !== 'Ref' || b?.t !== 'Ref') return undefined;
  const one = enumConstant(a.v);
  const other = one && enumConstant(b.v);
  return one && other ? one.name === other.name : sameSecond(a, b);
}

function sameIdText(a: string, b: string): boolean | undefined {
  const [x, y] = [validId18(a), validId18(b)];
  return x === undefined || y === undefined ? undefined : x === y;
}
