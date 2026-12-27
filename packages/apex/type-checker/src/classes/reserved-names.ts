// Checker: declarations — refuses the reserved words that parse as a name (cases compile/128-134, 160, 161, core/216-219).

import { RESERVED_NAMES } from '@napex/apex-parser';
import type * as A from '@napex/apex-parser';
import { isStatic } from './classes.ts';

interface Refusals {
  report(message: string, loc: A.Loc, rank?: number): void;
}

export function refuseReservedName(ck: Refusals, name: string, loc: A.Loc, rank?: number): void {
  if (RESERVED_NAMES.has(name.toLowerCase())) ck.report(`Identifier name is reserved: ${name}`, loc, rank);
}

export function refuseReservedMembers(ck: Refusals, d: A.ClassDecl, instanceFieldRank: number): void {
  if (!(d.typeKind === 'class' && d.name.toLowerCase() === 'exception')) refuseReservedName(ck, d.name, d.loc);
  for (const f of d.fields) refuseReservedName(ck, f.name, f.loc, isStatic(f) ? undefined : instanceFieldRank);
  for (const p of d.properties) refuseReservedName(ck, p.name, { ...p.loc, line: p.nameLine });
  for (const c of d.enumConstants) refuseReservedName(ck, c.name, c.loc);
  for (const m of [...d.constructors, ...d.methods]) for (const p of m.params) refuseReservedName(ck, p.name, p.loc);
}
