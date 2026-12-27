import { ApexException, NotImplementedError, findField, isCustomMetadata, isIdText, string, validId18, type FieldDescribe, type SObjectDescribe, type SourceLoc, type Value } from '@napex/apex-model';
import { csvRows } from './csv.ts';
import { NOT_A_NUMBER, csvValue, trimmed } from './csv-values.ts';
import { loadError } from './refusals.ts';

export interface CsvRecord {
  id: string | null;
  values: Map<FieldDescribe, Value>;
}

export interface CsvRecords {
  records: CsvRecord[];
  refusedNumber: boolean;
}

export interface CsvSource {
  text: string;
  resource: string;
  describe: SObjectDescribe;
  loadedIds: ReadonlyMap<string, string>;
  inJob?: boolean;
  loc: SourceLoc;
}

const refused = (message: string): ApexException => loadError('System.StringException', message);

const SYSTEM_DATES = new Set(['CreatedDate', 'LastModifiedDate', 'SystemModstamp']);

function columnsOf(header: string[], { describe, loc }: CsvSource): FieldDescribe[] {
  return header.map((written) => {
    const name = trimmed(written);
    if (!name && header.length > 1) throw new NotImplementedError('Test.loadData of a CSV with a column without a name', loc);
    const field = findField(describe, name);
    if (!field) throw refused(`Unknown field: ${written}`);
    return field;
  });
}

function referenceOf(field: FieldDescribe, text: string, line: number, { loadedIds, inJob, loc }: CsvSource): Value {
  const target = field.referenceTo?.[0];
  if (target === 'EntityDefinition') return string(text);
  if (target === 'FieldDefinition') throw new NotImplementedError(`Test.loadData of a field definition (${field.name})`, loc);
  const loaded = loadedIds.get(text);
  const real = isIdText(text) ? validId18(text) : undefined;
  if (loaded && real) throw new NotImplementedError(`Test.loadData of ${field.name} set to a record Id that an Id column gave too`, loc);
  if (loaded ?? real) return string((loaded ?? real)!);
  if (/^[0-9A-Za-z]{15}([0-9A-Za-z]{3})?$/.test(text)) throw new NotImplementedError(`Test.loadData of ${field.name} set to ${text}, which has the length of an Id`, loc);
  if (inJob) throw new NotImplementedError(`Test.loadData in a job of ${field.name} set to ${text}, an Id no load of the job gave`, loc);
  throw refused(`Invalid ID value on line ${line}: ${text}`);
}

function checkSettable(field: FieldDescribe, line: number, { describe, resource, loc }: CsvSource): void {
  if (field.rollup || field.autoNumber) throw new NotImplementedError(`Test.loadData of ${field.name}, which the org fills itself`, loc);
  if (field.formula !== undefined || (field.calculated && field.custom)) throw refused(`Error in CSV resource '${resource}' line ${line}: Cannot set the value of a calculated field`);
  if (!isCustomMetadata(describe) && !field.createable && !SYSTEM_DATES.has(field.name)) throw new NotImplementedError(`Test.loadData of ${field.name}, which is not createable`, loc);
}

export function csvRecords(source: CsvSource): CsvRecords {
  const { text, resource, loc } = source;
  const rows = csvRows(text, loc);
  const header = rows.next();
  if (header.done) throw new NotImplementedError('Test.loadData of an empty static resource', loc);
  const columns = columnsOf(header.value, source);
  const records: CsvRecord[] = [];
  const ids = new Set<string>();
  let refusedNumber = false;
  let line = 1;
  for (const cells of rows) {
    line++;
    if (cells.length > columns.length) throw refused(`Malformed CSV: '${resource}' line ${line} has ${cells.length} columns, expected ${columns.length}`);
    const record: CsvRecord = { id: null, values: new Map() };
    for (const [i, written] of cells.entries()) {
      const field = columns[i]!;
      const cell = trimmed(written);
      if (!cell) continue;
      if (field.name === 'Id') {
        if (ids.has(cell)) throw refused(`Duplicate ID value on line ${line}: ${cell}`);
        ids.add(cell);
        record.id = cell;
        continue;
      }
      checkSettable(field, line, source);
      const value = field.type === 'reference' ? referenceOf(field, cell, line, source) : csvValue(field, written, loc);
      if (value === NOT_A_NUMBER) refusedNumber = true;
      else record.values.set(field, value);
    }
    records.push(record);
  }
  if (!records.length) throw refused(`Static Resource has no content: ${resource}`);
  return { records, refusedNumber };
}
