import { describe, expect, it } from 'vitest';
import { nativeContext } from '@napex/apex-model/org-kit';
import { NotImplementedError, newSObject, putField, sobjectOf, string } from './index.ts';

describe('putField of a read-only field before API version 67', () => {
  it('raises a Gap for a field no recording covers', () => {
    const field = { name: 'Status', type: 'picklist' };
    const record = sobjectOf(newSObject({ name: 'AsyncApexJob', fields: [field] } as never))!;
    const ctx = nativeContext({ everyCallerBefore: () => true });
    expect(() => putField(ctx, record, field as never, string('Queued'))).toThrow(NotImplementedError);
  });
});
