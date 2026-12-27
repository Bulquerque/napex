import { describe, expect, it } from 'vitest';
import type { FieldDescribe, SObjectDescribe } from '@napex/apex-model';
import { csvRecords } from './csv-records.ts';

const loc = { file: 'x.cls', line: 1, col: 1 };
const field = (name: string, type: string, more: Partial<FieldDescribe> = {}): FieldDescribe => ({ name, type, createable: true, ...more });
const THING: SObjectDescribe = {
  name: 'Thing__c',
  keyPrefix: 'a00',
  fields: [
    field('Id', 'id'),
    field('Name', 'string'),
    field('Size__c', 'double'),
    field('On__c', 'date'),
    field('At__c', 'time'),
    field('Total__c', 'double', { rollup: {} as FieldDescribe['rollup'] }),
    field('CreatedById', 'reference', { createable: undefined }),
    field('Parent__c', 'reference', { referenceTo: ['Thing__c'] }),
  ],
} as SObjectDescribe;

const read = (text: string, loadedIds = new Map<string, string>()) => csvRecords({ text, resource: 'Things', describe: THING, loadedIds, loc });

describe('the records of a CSV Test.loadData reads', () => {
  it('leaves a blank cell and a cell the row lacks unset', () => {
    const { records } = read('Name,Size__c\n,1\nTwo\n');
    expect(records.map((r) => [...r.values.keys()].map((f) => f.name))).toEqual([['Size__c'], ['Name']]);
  });

  it('points a lookup at the record an earlier load gave that Id', () => {
    const { records } = read('Parent__c\n1\n', new Map([['1', 'a005B0000000001AAA']]));
    expect([...records[0]!.values.values()]).toEqual([{ t: 'String', v: 'a005B0000000001AAA' }]);
  });

  it('stops with a Gap in a job at an Id no load of the job gave', () => {
    expect(() => csvRecords({ text: 'Parent__c\n1\n', resource: 'Things', describe: THING, loadedIds: new Map(), inJob: true, loc })).toThrow('in a job');
  });

  it.each([
    ['a carriage return alone', 'Name\rOne'],
    ['an empty static resource', ''],
    ['a column without a name', 'Name,,Size__c\na,b,1\n'],
    ['the number 1f', 'Size__c\n1f\n'],
    ['the date 2026-01-31 10:00', 'On__c\n2026-01-31 10:00\n'],
    ['the date 2026-01-31+99:99', 'On__c\n2026-01-31+99:99\n'],
    ['a time field', 'At__c\n10:00:00\n'],
    ['Total__c, which the org fills itself', 'Total__c\n1\n'],
    ['CreatedById, which is not createable', 'CreatedById\n1\n'],
  ])('stops with a Gap at %s', (named, text) => {
    expect(() => read(text)).toThrow(named);
  });
});
