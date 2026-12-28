// The AccessLevel argument of the Database methods (cases dml/033-038, soql/073, tests/Tst_FieldAccess): checked; SYSTEM_MODE then runs the call without the running user's permissions (docs/explanation/design/principles.md, docs/explanation/design/access.md).

import { ApexException, type NativeContext, type Value } from '@napex/apex-model';
import { inMode } from '@napex/org/access';
import { orgRun } from '../apex-host/index.ts';
import { allOrNone } from './dml-call.ts';
import type { Verb } from '@napex/org/saving';

type Overload = { params: string[]; returns: string; impl: (ctx: NativeContext, args: Value[], ...rest: never[]) => Value };

export function withAccessLevels<T extends Record<string, Overload | Overload[]>>(statics: T): T {
  const wrap = (o: Overload): Overload => {
    const at = o.params.indexOf('System.AccessLevel');
    if (at < 0) return o;
    return {
      ...o,
      impl: (ctx, args) => {
        const mode = modeOf(args[at]);
        return mode ? inMode(orgRun(ctx), mode, () => o.impl(ctx, args)) : o.impl(ctx, args);
      },
    };
  };
  return Object.fromEntries(Object.entries(statics).map(([k, v]) => [k, Array.isArray(v) ? v.map(wrap) : wrap(v)])) as T;
}

export function modeOf(level: Value | undefined): 'system' | 'user' | undefined {
  const mode = (level as { v?: { native?: { mode?: string } } } | null | undefined)?.v?.native?.mode;
  return mode === 'SYSTEM_MODE' ? 'system' : mode === 'USER_MODE' ? 'user' : undefined;
}

export function requireAccessLevel(level: Value | undefined, argument: number): asserts level is NonNullable<Value> {
  if (level === null || level === undefined) throw new ApexException('System.NullPointerException', `Argument ${argument} cannot be null`);
}

export function checkAccessLevel(ctx: NativeContext, level: Value | undefined, argument: number): void {
  requireAccessLevel(level, argument);
  if (level.t !== 'Ref') return;
  const mode = (level.v.native as { mode?: string } | undefined)?.mode;
  if (mode === 'SYSTEM_MODE' && !ctx.runningTest() && !ctx.runningLive()) {
    throw new ApexException('System.SecurityException', 'Cannot use SYSTEM_MODE access level in anonymous execution of Apex.');
  }
}

export function accessFlag(ctx: NativeContext, flag: Value | undefined, verb: Verb | 'merge' | 'undelete', level: Value | undefined, argument: number): boolean {
  if (level !== null) allOrNone(flag, verb);
  checkAccessLevel(ctx, level, argument);
  return allOrNone(flag, verb);
}
