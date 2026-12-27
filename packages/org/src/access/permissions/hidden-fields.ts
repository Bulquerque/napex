// Whether the running user's describe leaves a field out.

import { type FieldDescribe } from '@napex/apex-model';

export function unseen(host: { hidesFields(): boolean }, f: FieldDescribe): boolean {
  return !!f.hidden && host.hidesFields();
}

const NEVER_DESCRIBED_NAMES = new Set(['fullname', 'isdeleted']);

export function undescribed(host: { hidesFields(): boolean }, f: FieldDescribe): boolean {
  return unseen(host, f) || (!!f.hidden && (f.type.toLowerCase() === 'complexvalue' || NEVER_DESCRIBED_NAMES.has(f.name.toLowerCase())));
}
