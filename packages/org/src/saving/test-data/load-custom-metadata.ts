import { NotImplementedError, findField, newSObject, sobjectOf, string, type ApexObject, type FieldDescribe, type SObjectDescribe, type SourceLoc, type Value } from '@napex/apex-model';
import { countDml, markDml, mdtTarget, metadataRows, runningJob, undoPoint, type MetadataRow } from '../../records/index.ts';
import { mixedDmlError } from '../checks/mixed-dml.ts';
import type { SaveHost } from '../save-host.ts';
import type { CsvRecord } from './csv-records.ts';
import { readLoaded } from './loaded-rows.ts';
import { loadError, loadRefusal, testEnded } from './refusals.ts';
import type { Querier } from '../../querying/index.ts';

const REQUIRED = ['DeveloperName', 'MasterLabel'];
const NAMED_BY_THE_ORG = new Set(['Label', 'QualifiedApiName']);

function rawOf(host: SaveHost, field: FieldDescribe, value: Exclude<Value, null>): string | number | boolean {
  const target = mdtTarget(field);
  if (target && value.t === 'String') {
    const parent = metadataRows(host.run, target).find((r) => r.Id === value.v);
    if (!parent) throw new NotImplementedError(`Test.loadData of ${field.name} set to a ${target} record this transaction did not load`, host.loc);
    return String(parent.QualifiedApiName);
  }
  if (value.t === 'Decimal') return value.v.toNumber();
  if (value.t === 'String' || value.t === 'Integer' || value.t === 'Boolean') return value.v;
  throw new NotImplementedError(`Test.loadData of a ${field.type} field of a custom metadata type (${field.name})`, host.loc);
}

function checkType(d: SObjectDescribe, { values }: CsvRecord, loc: SourceLoc): void {
  if (d.validationRules?.length) throw new NotImplementedError(`Test.loadData of ${d.name}, which has validation rules`, loc);
  for (const field of d.fields) {
    if (!field.name.endsWith('__c')) continue;
    if (field.unique) throw new NotImplementedError(`Test.loadData of ${d.name}, whose field ${field.name} is unique`, loc);
    if (!field.nillable && field.type !== 'boolean' && !values.has(field)) throw new NotImplementedError(`Test.loadData of a ${d.name} record without the required ${field.name}`, loc);
  }
}

function checkValue(host: SaveHost, field: FieldDescribe, value: Exclude<Value, null>): void {
  if (field.name === 'NamespacePrefix' || (field.name === 'Language' && value.v !== 'en_US')) throw new NotImplementedError(`Test.loadData of ${field.name} of a custom metadata type`, host.loc);
  if (value.t === 'String' && field.type !== 'reference' && field.length !== undefined && value.v.length > field.length) throw testEnded();
  if (value.t === 'String' && field.restrictedPicklist && !field.picklist?.some((p) => p.value === value.v)) throw new NotImplementedError(`Test.loadData of ${field.name} set to a value its picklist lacks`, host.loc);
  if (value.t === 'Decimal' && Number(value.v.toNumber().toFixed(field.scale ?? 0)) !== value.v.toNumber()) throw new NotImplementedError(`Test.loadData of ${field.name} set to a number with more decimals than it has`, host.loc);
  if (field.referenceTo?.[0] === 'EntityDefinition' && value.t === 'String' && host.sobject(value.v)?.name !== value.v) throw new NotImplementedError(`Test.loadData of ${field.name} set to ${value.v}, which is no object of the schema`, host.loc);
  if (value.t === 'Decimal' && field.precision !== undefined && Math.abs(value.v.toNumber()) >= 10 ** (field.precision - (field.scale ?? 0))) throw new NotImplementedError(`Test.loadData of ${field.name} set to a number too large for it`, host.loc);
}

function rowOf(host: SaveHost, d: SObjectDescribe, record: CsvRecord): MetadataRow {
  const { values } = record;
  const { loc } = host;
  const missing = REQUIRED.filter((name) => !values.has(findField(d, name)!));
  if (missing.length) throw loadError('System.SObjectException', `Required fields are missing: [${missing.join(', ')}]`);
  checkType(d, record, loc);
  const row: Record<string, string | number | boolean | null> = {};
  for (const [field, value] of values) {
    checkValue(host, field, value!);
    row[field.name] = rawOf(host, field, value!);
  }
  const name = String(row.DeveloperName);
  if (/\s/.test(name)) throw testEnded();
  if (!/^[A-Za-z](_?[A-Za-z0-9])*$/.test(name)) throw new NotImplementedError(`Test.loadData of the custom metadata record name ${name}`, host.loc);
  return { ...row, Id: host.run.store.records.mint(d.keyPrefix!), Label: row.MasterLabel!, QualifiedApiName: name, NamespacePrefix: null, Language: 'en_US' };
}

function addRows(host: SaveHost, d: SObjectDescribe, records: readonly CsvRecord[]): MetadataRow[] {
  const { run, loc } = host;
  const mixed = mixedDmlError({ runAs: run.user.runAs, job: runningJob(run), firstDml: run.saves.firstDml }, [newSObject(d)]);
  if (mixed) throw loadRefusal(mixed, loc);
  countDml(run, records.length, loc);
  markDml(run);
  const taken = new Set(metadataRows(run, d.name).map((r) => String(r.DeveloperName).toLowerCase()));
  const rows = records.map((record) => {
    const row = rowOf(host, d, record);
    const name = String(row.DeveloperName).toLowerCase();
    if (taken.has(name)) throw new NotImplementedError(`Test.loadData of a second ${d.name} record named ${String(row.DeveloperName)}`, loc);
    taken.add(name);
    return row;
  });
  run.loadedMetadata.set(d.name, [...(run.loadedMetadata.get(d.name) ?? []), ...rows]);
  return rows;
}

export function loadCustomMetadata(host: SaveHost, querier: Querier, d: SObjectDescribe, records: readonly CsvRecord[]): ApexObject[] {
  if (!d.keyPrefix) throw new NotImplementedError(`Test.loadData of ${d.name}, which has no key prefix in the schema`, host.loc, 'project-data');
  if (d.name.split('__').length > 2) throw new NotImplementedError(`Test.loadData of ${d.name}, a custom metadata type of a namespace`, host.loc);
  const before = undoPoint(host.run);
  let rows: MetadataRow[];
  try {
    rows = addRows(host, d, records);
  } catch (err) {
    before.refuse();
    throw err;
  }
  const loaded = readLoaded(host.run, querier, d, rows.map((r) => String(r.Id)));
  loaded.forEach((object, i) => {
    const { fields } = sobjectOf(object)!;
    for (const name of NAMED_BY_THE_ORG) {
      const field = findField(d, name);
      const given = field && records[i]!.values.get(field);
      if (given?.t === 'String') fields.set(name.toLowerCase(), { name, value: string(given.v) });
      else fields.delete(name.toLowerCase());
    }
  });
  return loaded;
}
