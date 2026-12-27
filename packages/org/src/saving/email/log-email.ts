// A single email a flow logs (Send Email with logEmailOnSend): what the org refuses of its recipient and related record, and the Task, EmailMessage and relations it leaves (cases dml/998, 999, 1000).

import { NotImplementedError, string, type LoggedEmail, type LogRefusal, type Value } from '@napex/apex-model';
import type { SaveHost } from '../save-host.ts';
import { insertUnstamped, isId, saveEmailActivity, senderOf, whatProblem } from './email-activity.ts';

interface Recipient {
  id: string;
  object: 'Contact' | 'Lead';
  address: string;
}

const codeHidden = (code: string, text: string): LogRefusal => ({ code, text: `${text}\n`, hidesCode: true });

const malformed = (id: string): LogRefusal => ({ code: 'MALFORMED_ID', text: `bad id ${id}\n` });

const gap = (host: SaveHost, what: string) => new NotImplementedError(`Send Email that logs ${what}`, host.loc);

function recipientOf(host: SaveHost, id: string): Recipient | LogRefusal {
  if (!isId(id)) return malformed(id);
  const row = host.run.store.records.get(id);
  const kind = row?.describe.name;
  if (row?.deleted && kind === 'Contact') return codeHidden('ENTITY_IS_DELETED', 'entity is deleted');
  if (!row || row.deleted) throw gap(host, `an email to the recipient ${id}`);
  if (kind === 'Account') return codeHidden('INVALID_TYPE_FOR_OPERATION', `Only User, Contact, Lead, or Person objects are allowed for targetObjectId: ${id.slice(0, 15)}.`);
  if (kind !== 'Contact' && kind !== 'Lead') throw gap(host, `an email to a ${kind} recipient`);
  const address = row.fields.get('email')?.value;
  if (address?.t === 'String' && address.v) return { id, object: kind, address: address.v };
  if (kind === 'Lead') throw gap(host, 'an email to a Lead without an email address');
  return codeHidden('INVALID_EMAIL_ADDRESS', `The target object's email address "null" is not valid`);
}

function relatedProblem(host: SaveHost, id: string, recipient: Recipient | null): LogRefusal | null {
  if (!isId(id)) return malformed(id);
  const row = host.run.store.records.get(id);
  if (row?.deleted) throw gap(host, 'an email related to a deleted record');
  if (!row) {
    const missing = whatProblem(host, id, true);
    return missing && { code: missing.code, text: `${missing.message}\n` };
  }
  const kind = row.describe.name;
  if (kind === 'Contact' && !recipient) return codeHidden('INVALID_ID_FIELD', 'SaveAsActivity is not allowed with whatId that is not supported as a task whatId.');
  if (kind !== 'Account' && kind !== 'Opportunity') throw gap(host, `an email related to a ${kind}`);
  if (recipient?.object !== 'Lead') return null;
  if (kind !== 'Account') throw gap(host, `an email to a Lead related to an ${kind}`);
  return codeHidden('INVALID_ID_FIELD', 'WhatId is not available with saveAsActivity for sending emails to Leads.');
}

export function logEmail(host: SaveHost, mail: LoggedEmail): LogRefusal | null {
  const [address, ...others] = mail.addresses;
  if (others.length || address?.includes(',')) throw gap(host, 'several addresses');
  if (address !== undefined && !/^[^\s@]+@[^\s@]+\.[A-Za-z]{2,}$/.test(address)) throw gap(host, `an email to the address ${address}`);
  if (address === undefined && mail.recipientId === null) throw gap(host, 'an email without a recipient');

  const found = mail.recipientId === null ? null : recipientOf(host, mail.recipientId);
  if (found && 'code' in found) {
    if (mail.relatedId !== null) throw gap(host, `an email whose recipient is refused (${found.code}) with a related record`);
    return found;
  }
  if (found && address !== undefined) throw gap(host, 'an email to a recipient and an address');
  const refused = mail.relatedId === null ? null : relatedProblem(host, mail.relatedId, found);
  if (refused) return refused;

  const to = found?.address ?? address!;
  const messageId = saveEmailActivity(host, { whoId: found?.id ?? null, whatId: mail.relatedId, subject: mail.subject, to: [to], cc: null, bcc: null, plain: mail.body, html: null, orgWide: false });
  saveRelations(host, messageId, found, to);
  return null;
}

const idAndType = (r: Recipient): [string, Value][] => [['RelationId', string(r.id)], ['RelationObjectType', string(r.object)]];

function saveRelations(host: SaveHost, messageId: string, recipient: Recipient | null, to: string): void {
  const relation = host.sobject('EmailMessageRelation');
  if (!relation) throw new NotImplementedError('the relations of a logged email, in a schema without EmailMessageRelation', host.loc, 'project-data');
  const insert = (values: [string, Value][]) => insertUnstamped(host, relation, [['EmailMessageId', string(messageId)], ...values]);
  insert([
    ['RelationType', string('ToAddress')],
    ['RelationAddress', string(to)],
    ...(recipient ? idAndType(recipient) : []),
  ]);
  insert([['RelationType', string('FromAddress')], ['RelationAddress', senderOf(host, 'FromAddress', 'address', false)]]);
}
