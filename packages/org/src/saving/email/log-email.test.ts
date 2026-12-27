import { describe, expect, it } from 'vitest';
import { fakeHost } from '../../../test/fake-host.ts';
import type { LoggedEmail } from '@napex/apex-model';
import { logEmail } from './log-email.ts';

const mail = (stated: Partial<LoggedEmail> = {}): LoggedEmail => ({ addresses: ['a@example.com'], recipientId: null, relatedId: null, subject: 's', body: 'b', ...stated });

describe('logEmail', () => {
  it('stops at several addresses, whose order the org does not keep', () => {
    const { host } = fakeHost([]);
    expect(() => logEmail(host, mail({ addresses: ['a@example.com', 'b@example.com'] }))).toThrow('several addresses');
    expect(() => logEmail(host, mail({ addresses: ['a@example.com,b@example.com'] }))).toThrow('several addresses');
  });

  it('refuses an Id that is none', () => {
    const { host } = fakeHost([]);
    expect(logEmail(host, mail({ addresses: [], recipientId: 'abc' }))).toEqual({ code: 'MALFORMED_ID', text: 'bad id abc\n' });
    expect(logEmail(host, mail({ relatedId: 'abc' }))).toEqual({ code: 'MALFORMED_ID', text: 'bad id abc\n' });
  });
});
