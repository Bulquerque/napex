// A seeded RecordType row gives a record type of the project the Id its org gave it, which source cannot say (docs/explanation/design/project.md).

import type { OrgSchema, SeedRecord, SObjectDescribe } from '@napex/apex-model';
import { RUNNING_USER_ID } from '@napex/org/records';
import type { OpenedProject } from '../open/index.ts';

type Row = ReturnType<OpenedProject['setupRecords']>[number]['rows'][number];

export function withSeededRecordTypes(project: OpenedProject, seed: readonly SeedRecord[]): { project: OpenedProject; seed: readonly SeedRecord[] } {
  const given = seed.filter((r) => r.sobject === 'RecordType');
  if (!given.length) return { project, seed };
  const own = project.setupRecords(RUNNING_USER_ID).find((s) => s.sobject === 'RecordType')?.rows ?? [];
  const byName = new Map(own.map((row) => [nameOf(String(row.SobjectType), String(row.DeveloperName)), row]));
  const ids = new Map<string, string>();
  const rows = new Map<string, Row>();
  const taken = new Set<SeedRecord>();
  for (const record of given) {
    const text = new Map(record.fields.flatMap((f) => (f.value?.t === 'String' ? [[f.name, f.value.v] as const] : [])));
    const type = text.get('SobjectType');
    const developerName = text.get('DeveloperName');
    if (!type || !developerName) continue;
    const row = byName.get(nameOf(project.schema.sobject(type)?.name ?? type, developerName));
    if (!row) continue;
    const id = String(row.Id);
    const given = record.madeId ? id : record.id;
    if (given !== id) ids.set(id, given);
    const unsaid = [...text].filter(([field]) => row[field] === undefined || row[field] === null);
    rows.set(id, { ...row, ...Object.fromEntries(unsaid), Id: given });
    taken.add(record);
  }
  if (!taken.size) return { project, seed };
  return {
    project: {
      ...project,
      schema: underSeededIds(project.schema, ids),
      setupRecords: (runningUser, organization) => project.setupRecords(runningUser, organization).map((set) => (set.sobject === 'RecordType' ? { ...set, rows: set.rows.map((row) => rows.get(String(row.Id)) ?? row) } : set)),
    },
    seed: seed.filter((r) => !taken.has(r)),
  };
}

const nameOf = (object: string, developerName: string): string => `${object}.${developerName}`.toLowerCase();

function underSeededIds(schema: OrgSchema, ids: ReadonlyMap<string, string>): OrgSchema {
  const made = new WeakMap<SObjectDescribe, SObjectDescribe>();
  const seeded = (d: SObjectDescribe | undefined): SObjectDescribe | undefined => {
    if (!d?.recordTypes?.some((r) => r.id && ids.has(r.id))) return d;
    let out = made.get(d);
    if (!out) made.set(d, (out = { ...d, recordTypes: d.recordTypes.map((r) => (r.id && ids.has(r.id) ? { ...r, id: ids.get(r.id)! } : r)) }));
    return out;
  };
  return { ...schema, sobject: (name, opts) => seeded(schema.sobject(name, opts)), sobjectByKeyPrefix: (prefix) => seeded(schema.sobjectByKeyPrefix(prefix)) };
}
