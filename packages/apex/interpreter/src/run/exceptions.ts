// Interpreter: exceptions — the Apex object of a raised error, the catch clause that takes it, and what `throw` raises.

import type { Run } from './run.ts';
import type * as A from '@napex/apex-parser';
import { ApexException, NotImplementedError, toApexString, type ApexObject, type Value } from '@napex/apex-model';
import type { UserClass } from '@napex/apex-type-checker';
import { isUncatchable } from './catchable.ts';
import { typeOf } from '../operators/literals.ts';
import { callMethod } from '../calls/calls.ts';
import { callNative, nativeMethod } from '../calls/frames.ts';
import { isInstance, resolveType } from '../types/typing.ts';

export function catchClause(rt: Run, s: A.TryStmt, err: ApexException, owner: UserClass | undefined): { at: number; obj: ApexObject } | undefined {
  if (isUncatchable(err) || !s.catches.length) return undefined;
  const obj = exceptionObject(rt, err);
  const at = s.catches.findIndex((clause) => isInstance(rt.program, obj, resolveType(rt.program, clause.type, owner)));
  return at < 0 ? undefined : { at, obj };
}

export function exceptionObject(rt: Run, err: ApexException): ApexObject {
  if (err.object) return err.object;
  const native = rt.program.natives.findClass(err.type);
  const raised = rt.program.natives.lineage(native).find((c) => c.raised)?.raised;
  if (!native || !raised) throw new NotImplementedError(`catching ${err.type}`, err.loc ?? rt.here);
  const obj: ApexObject = { type: { name: native.name, args: [] }, fields: new Map() };
  raised(rt.context(err.loc ?? rt.here, rt.raisedStack(err)), obj, err);
  err.object = obj;
  return obj;
}

export function throwValue(rt: Run, v: Value, loc: A.Loc): ApexException | NotImplementedError {
  if (v === null) return new NotImplementedError('throw null', loc);
  if (v.t !== 'Ref' || !isInstance(rt.program, v.v, { native: rt.program.natives.findClass('Exception')! })) {
    return new NotImplementedError(`throw of a ${typeOf(v)}`, loc);
  }
  const text = (x: Value) => (x === null ? 'null' : toApexString(x));
  const raw = (name: string) => callNative(rt, nativeMethod(rt, v, name, [])!, v, [], loc);
  const line = raw('getLineNumber');
  const err = new ApexException(
    text(callMethod(rt, v, 'getTypeName', [], loc)),
    text(raw('getMessage')),
    line?.t === 'Integer' ? { file: loc.file, line: line.v, col: 0 } : null,
  );
  err.object = v.v;
  return err;
}

export function testFailure(rt: Run, err: ApexException): { message: string; stackTrace: string } {
  if (err.bareInTestResult) return { message: err.message, stackTrace: '' };
  if (err.externalEntryOnly || err.noApexFrame) return { message: `${err.type}: ${err.message}`, stackTrace: 'External entry point' };
  const obj = exceptionObject(rt, err);
  const trace = callMethod(rt, { t: 'Ref', v: obj }, 'getStackTraceString', [], rt.here);
  const frames = trace?.t === 'String' ? trace.v : '';
  const platform = err.loc === null && trace?.t === 'String' && !frames;
  const outsideApex = err.externalEntry && !err.systemCode && frames;
  return { message: `${err.type}: ${err.message}`, stackTrace: platform ? 'External entry point' : outsideApex ? `External entry point\n${frames}` : frames };
}
