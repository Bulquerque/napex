import { NotImplementedError, findField, getField, sobjectOf, string, type ApexObject, type SObjectDescribe, type SourceLoc } from '@napex/apex-model';
import { query, type Querier } from '../../querying/index.ts';
import type { OrgRun } from '../../records/index.ts';

const LEFT_OUT_TYPES = new Set(['address', 'location']);
const LEFT_OUT: Readonly<Record<string, readonly string[]>> = {
  Account: ['PhotoUrl'],
  Contact: ['Name', 'PhotoUrl'],
  Opportunity: ['Fiscal', 'FiscalQuarter', 'FiscalYear'],
  Product2: ['CanUseQuantitySchedule', 'CanUseRevenueSchedule'],
};

export function checkLoadable(d: SObjectDescribe, loc: SourceLoc): void {
  if (!/__(c|mdt)$/i.test(d.name) && !LEFT_OUT[d.name]) throw new NotImplementedError(`Test.loadData of ${d.name}`, loc);
}

export function readLoaded(run: OrgRun, querier: Querier, d: SObjectDescribe, ids: readonly string[]): ApexObject[] {
  const read = d.fields.filter((f) => !LEFT_OUT_TYPES.has(f.type) && !LEFT_OUT[d.name]?.includes(f.name));
  const { rows } = query(run, querier, {
    from: d.name,
    select: read.map((f) => ({ kind: 'field', path: [f.name] })),
    where: { kind: 'compare', path: ['Id'], op: 'in', value: ids.map(string) },
    orderBy: [],
    mode: 'system',
  });
  const id = findField(d, 'Id')!;
  const byId = new Map(rows.map((row) => [getField(sobjectOf(row)!, id)?.v, row]));
  return ids.map((loaded) => {
    const row = byId.get(loaded);
    if (!row) throw new NotImplementedError(`Test.loadData of a ${d.name} record that is gone when the save ends`, querier.loc);
    const state = sobjectOf(row)!;
    for (const [key, slot] of state.fields) if (slot.value === null) state.fields.delete(key);
    state.parents.clear();
    delete state.queried;
    return row;
  });
}
