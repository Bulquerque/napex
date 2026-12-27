// Publishing through EventBus: in user mode the running user needs read and create on the event (cases events/Tst_PublishAccess, events/Tst_PlainPublishAccess).

import type { SaveHost } from '../save-host.ts';
import { sobjectOf } from '@napex/apex-model';
import { accessView } from '../../access/index.ts';
import { countDml } from '../../records/index.ts';
import { save } from '../order-of-execution/save.ts';
import type { RowResult, SaveRequest } from '../order-of-execution/types.ts';

export function publishChecked(host: SaveHost, request: SaveRequest): RowResult[] {
  const { rows } = request;
  const access = accessView(host.run, host.caller);
  const event = rows.length ? sobjectOf(rows[0]!)!.describe : null;
  if (!event || !access.enforcedOnSave()) return save(host, request);
  const reads = access.grantsEvent(event, 'read');
  if (reads && access.grantsEvent(event, 'create')) return save(host, request);
  countDml(host.run, rows.length, host.loc);
  const message = reads ? `DML operation INSERT not allowed on ${event.name}` : `Access to entity '${event.name}' denied`;
  return rows.map(() => ({ id: null, errors: [{ code: 'CANNOT_INSERT_UPDATE_ACTIVATE_ENTITY', message, fields: [] }] }));
}
