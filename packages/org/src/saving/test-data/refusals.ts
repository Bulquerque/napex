import { ApexException, NotImplementedError, uncatchableException, type SourceLoc } from '@napex/apex-model';
import type { RowError } from '../order-of-execution/types.ts';

const SHOWN = new Set(['REQUIRED_FIELD_MISSING', 'FIELD_CUSTOM_VALIDATION_EXCEPTION', 'INVALID_OR_NULL_FOR_RESTRICTED_PICKLIST', 'MIXED_DML_OPERATION']);
const ENDS_THE_TEST = new Set(['STRING_TOO_LONG', 'FIELD_INTEGRITY_EXCEPTION']);

export const loadError = (type: string, message: string): ApexException => Object.assign(new ApexException(type, message), { systemCode: true });

export const testEnded = (): ApexException => Object.assign(uncatchableException('System.UnexpectedException', 'Validation Errors While Saving Record(s)'), { bareInTestResult: true });

export function loadRefusal({ code, message, duplicate }: RowError, loc: SourceLoc): Error {
  if (ENDS_THE_TEST.has(code)) return testEnded();
  const byTrigger = code === 'CANNOT_INSERT_UPDATE_ACTIVATE_ENTITY' && /^\S+: execution of (Before|After)Insert\n/.test(message);
  if ((SHOWN.has(code) || byTrigger) && !duplicate) return loadError('System.SObjectException', message.replace(/^.*: (?=bad value for restricted picklist field: )/, ''));
  return new NotImplementedError(`Test.loadData of a record the save refuses with ${code} (${message})`, loc);
}
