// Checker: declarations — which of two problems a class reports: declarations, then each inner class in turn, then the class itself; in one class by phase, then by line (cases compile/133, 134, 139, 152, 161, inherit/011, objects/008).

import type { UserClass } from './classes.ts';

export const DECLARATION = 0;

const PHASE = { accessor: 1, value: 2, rest: 3 };

const PHASES = 10;

const OUTERMOST = 1_000_000;

export const UNRANKED = OUTERMOST + PHASE.rest;

export function rankOf(phase: keyof typeof PHASE, cls: UserClass): number {
  const turn = cls.outer ? [...cls.outer.inner.values()].indexOf(cls) * PHASES : OUTERMOST;
  return turn + PHASE[phase];
}
