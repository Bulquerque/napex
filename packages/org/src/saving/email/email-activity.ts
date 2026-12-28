// Email: the check of the record a single email is related to, and the Task and EmailMessage it leaves (cases messaging/151, 153, tests/Tst_SentEmailFrom, dml/998).

import type { SaveHost } from '../save-host.ts';
import type { SObjectDescribe } from '@napex/apex-model';
import { MS_PER_DAY, NotImplementedError, boolean, dateValue, datetimeValue, nowMs, string, type Value, unreadScalar } from '@napex/apex-model';
import { runningTimeZone, runningUserId } from '../../records/index.ts';
import type { StoredFields } from '../../records/index.ts';
import { offsetAt } from '@napex/apex-values';

export const isId = (v: string): boolean => /^[0-9a-zA-Z]{15}([0-9a-zA-Z]{3})?$/.test(v);

export function whatProblem(host: SaveHost, whatId: string, saveAsActivity: boolean): { code: string; message: string } | null {
  const row = host.run.store.records.get(whatId);
  if (!row || row.deleted) {
    if (isId(whatId) && !whatId.startsWith('005')) return { code: 'INVALID_CROSS_REFERENCE_KEY', message: 'invalid cross reference id' };
    throw new NotImplementedError(`sendEmail with the whatId ${whatId}`, host.loc);
  }
  if (!saveAsActivity) throw new NotImplementedError('sendEmail with a whatId and saveAsActivity false', host.loc);
  return null;
}

function unreadText(host: SaveHost, feature: string): Value {
  const { loc } = host;
  return unreadScalar('String', () => {
    throw new NotImplementedError(feature, loc);
  });
}

export function senderOf(host: SaveHost, field: string, part: 'address' | 'name', orgWide: boolean): Value {
  if (orgWide) return unreadText(host, `the ${field} of an email sent from an org-wide address`);
  const user = host.run.store.records.get(runningUserId(host.run));
  const held = (name: string) => {
    const v = user?.fields.get(name)?.value;
    return v?.t === 'String' && v.v ? v.v : undefined;
  };
  const found = part === 'address' ? held('email')?.toLowerCase() : [held('firstname'), held('lastname')].filter(Boolean).join(' ');
  return found ? string(found) : unreadText(host, `the ${field} of an email sent by a user the run has no ${part} of`);
}

export type Body = string | { unread: string } | null;

const bodyValue = (host: SaveHost, body: Body): Value | null => (body === null ? null : typeof body === 'string' ? string(body) : unreadText(host, body.unread));

function description(host: SaveHost, to: string, cc: string, bcc: string, subject: string, body: Body): Value {
  if (body !== null && typeof body !== 'string') return unreadText(host, body.unread);
  return string(`To: ${to}\nCC: ${cc}\nBCC: ${bcc}\nAttachment: --none--\n\nSubject: ${subject}\nBody:\n${body ?? ''}`);
}

const fieldsOf = (values: [string, Value][]): StoredFields => new Map(values.map(([n, v]) => [n.toLowerCase(), { name: n, value: v }]));
const lines = (list: (string | null)[] | null) => (list ?? []).filter((x): x is string => x !== null).join(', ');

export function insertUnstamped(host: SaveHost, describe: SObjectDescribe, values: [string, Value][]): string {
  const records = host.run.store.records;
  const id = records.insert(describe, fieldsOf(values), { asIs: true });
  records.update(id, (held) => void held.set('id', { name: 'Id', value: string(id) }), { asIs: true });
  return id;
}

export function saveEmailActivity(host: SaveHost, mail: { whoId: string | null; whatId: string | null; subject: string | null; to: (string | null)[] | null; cc: (string | null)[] | null; bcc: (string | null)[] | null; plain: Body; html: Body; taskBody?: Body; templateId?: string; orgWide: boolean }): string {
  const records = host.run.store.records;
  const task = host.sobject('Task');
  const message = host.sobject('EmailMessage');
  if (!task || !message) throw new NotImplementedError('the activity of a sent email, in a schema without Task or EmailMessage', host.loc, 'project-data');
  const subject = mail.subject ?? '';
  const body = mail.taskBody ?? mail.plain ?? mail.html;
  const now = nowMs();
  const today = Math.floor((now + offsetAt(runningTimeZone(host.run, host.loc), now)) / MS_PER_DAY);
  const taskId = mail.whoId === null && mail.whatId === null ? null : records.insert(
    task,
    fieldsOf([
      ['Subject', string(`Email: ${subject}`)],
      ['Status', string('Completed')],
      ['Priority', string('Normal')],
      ['TaskSubtype', string('Email')],
      ['IsClosed', boolean(true)],
      ['WhoId', mail.whoId === null ? null : string(mail.whoId)],
      ['WhatId', mail.whatId === null ? null : string(mail.whatId)],
      ['ActivityDate', dateValue(today)],
      ['OwnerId', string(runningUserId(host.run))],
      ['Description', description(host, lines(mail.to), lines(mail.cc), lines(mail.bcc), subject, body)],
    ]),
  );
  return insertUnstamped(
    host,
    message,
    [
      ['Subject', string(subject)],
      ['ToAddress', string(lines(mail.to))],
      ['FromAddress', senderOf(host, 'FromAddress', 'address', mail.orgWide)],
      ['FromName', senderOf(host, 'FromName', 'name', mail.orgWide)],
      ['ValidatedFromAddress', senderOf(host, 'ValidatedFromAddress', 'address', mail.orgWide)],
      ['Status', string('3')],
      ['Incoming', boolean(false)],
      ['TextBody', bodyValue(host, mail.plain)],
      ['HtmlBody', bodyValue(host, mail.html)],
      ['RelatedToId', mail.whatId === null ? null : string(mail.whatId)],
      ['ActivityId', taskId === null ? null : string(taskId)],
      ['MessageDate', datetimeValue(now)],
      ...(mail.templateId === undefined ? [] : [['EmailTemplateId', string(mail.templateId)] as [string, Value]]),
    ],
  );
}
