import { mkdirSync, mkdtempSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { dirname, join } from 'node:path';
import { afterAll, describe, expect, it } from 'vitest';
import { assembleRun, openProject, readOrgData } from '@napex/project';

const root = mkdtempSync(join(tmpdir(), 'napex-record-type-ids-'));
afterAll(() => rmSync(root, { recursive: true, force: true }));

function write(path: string, text: string): void {
  mkdirSync(dirname(join(root, path)), { recursive: true });
  writeFileSync(join(root, path), text);
}

const xml = (type: string, body: string) => `<?xml version="1.0" encoding="UTF-8"?><${type} xmlns="http://soap.sforce.com/2006/04/metadata">${body}</${type}>`;
const objects = 'force-app/objects';

write('sfdx-project.json', JSON.stringify({ packageDirectories: [{ path: 'force-app' }] }));
for (const name of ['Order__c', 'Line__c']) write(`${objects}/${name}/${name}.object-meta.xml`, xml('CustomObject', `<label>${name}</label><pluralLabel>${name}</pluralLabel>`));
for (const name of ['Big', 'Small']) write(`${objects}/Order__c/recordTypes/${name}.recordType-meta.xml`, xml('RecordType', `<fullName>${name}</fullName><active>true</active><label>${name} order</label>`));
write(
  `${objects}/Line__c/fields/Order__c.field-meta.xml`,
  xml(
    'CustomField',
    '<fullName>Order__c</fullName><label>Order</label><type>Lookup</type><referenceTo>Order__c</referenceTo><relationshipName>Lines</relationshipName><lookupFilter><active>true</active><filterItems><field>Order__c.RecordType.Name</field><operation>equals</operation><value>Big order</value></filterItems><isOptional>false</isOptional></lookupFilter>',
  ),
);

const BIG = '012000000000001AAA';
const SMALL = '012000000000002AAA';
write('seed/RecordType.csv', `Id,SobjectType,DeveloperName,Description\n${BIG.slice(0, 15)},Order__c,big,The big one\n${SMALL},order__c,Small,\n`);

write(
  'force-app/classes/SeededTest.cls',
  `@IsTest public class SeededTest {
    @IsTest static void described() {
      Schema.DescribeSObjectResult d = Order__c.SObjectType.getDescribe();
      Assert.areEqual('${BIG}', d.getRecordTypeInfosByDeveloperName().get('Big').getRecordTypeId());
      Assert.areEqual('${SMALL}', d.getRecordTypeInfosByName().get('Small order').getRecordTypeId());
    }
    @IsTest static void queried() {
      List<RecordType> types = [SELECT Id, Name, IsActive, Description FROM RecordType WHERE SobjectType = 'Order__c' ORDER BY DeveloperName];
      Assert.areEqual(2, types.size());
      Assert.areEqual('${BIG}', types[0].Id);
      Assert.areEqual('Big order', types[0].Name);
      Assert.areEqual(true, types[0].IsActive);
      Assert.areEqual('The big one', types[0].Description);
      Assert.areEqual('${SMALL}', types[1].Id);
    }
    @IsTest static void saved() {
      Order__c big = new Order__c(RecordTypeId = '${BIG}');
      insert big;
      Assert.areEqual('Big order', [SELECT RecordType.Name FROM Order__c WHERE Id = :big.Id].RecordType.Name);
      insert new Line__c(Order__c = big.Id);
    }
    @IsTest static void filtered() {
      Order__c small = new Order__c(RecordTypeId = '${SMALL}');
      insert small;
      Database.SaveResult r = Database.insert(new Line__c(Order__c = small.Id), false);
      Assert.areEqual(StatusCode.FIELD_FILTER_VALIDATION_EXCEPTION, r.getErrors()[0].getStatusCode());
    }
    @IsTest static void unknown() {
      insert new Order__c(RecordTypeId = '012000000000009AAA');
    }
  }`,
);

describe('a seeded RecordType row', () => {
  it('gives its record type the Id the org gave it', () => {
    const project = openProject(root);
    const run = assembleRun(project, { seed: readOrgData(project, join(root, 'seed')).records });
    const { methods } = run.forClass('SeededTest', () => {}).runTests('SeededTest');
    expect(methods.map((m) => [m.name, m.outcome, m.notImplemented?.replace(/ \([^)]*\)$/, '') ?? m.message])).toEqual([
      ['described', 'Pass', null],
      ['filtered', 'Pass', null],
      ['queried', 'Pass', null],
      ['saved', 'Pass', null],
      ['unknown', 'Fail', 'not implemented: lookup RecordTypeId set to a RecordType record that is not there'],
    ]);
    expect(run.project.schema.sobject('Order__c')!.recordTypes!.filter((r) => !r.master).map((r) => r.id)).toEqual([BIG, SMALL]);
  });

  it('is refused when a second row names the same record type', () => {
    write('twice/RecordType.csv', `Id,SobjectType,DeveloperName\n${BIG},Order__c,Big\n${SMALL},order__c,BIG\n`);
    expect(() => readOrgData(openProject(root), join(root, 'twice'))).toThrow(/RecordType\.csv row 3: the record type order__c\.BIG is in the seed twice/i);
  });

  it('without an Id leaves the record type the Id it has, and adds no second record', () => {
    write('nameless/RecordType.csv', 'SobjectType,DeveloperName,Description\nOrder__c,Big,The big one\n');
    write('force-app/classes/NamelessTest.cls', `@IsTest public class NamelessTest {
      @IsTest static void once() {
        List<RecordType> types = [SELECT Id, Description FROM RecordType WHERE SobjectType = 'Order__c' AND DeveloperName = 'Big'];
        Assert.areEqual(1, types.size());
        Assert.areEqual(Order__c.SObjectType.getDescribe().getRecordTypeInfosByDeveloperName().get('Big').getRecordTypeId(), types[0].Id);
        Assert.areEqual('The big one', types[0].Description);
      }
    }`);
    const project = openProject(root);
    const derived = project.schema.sobject('Order__c')!.recordTypes!.find((r) => r.developerName === 'Big')!.id;
    const run = assembleRun(project, { seed: readOrgData(project, join(root, 'nameless')).records });
    const { methods } = run.forClass('NamelessTest', () => {}).runTests('NamelessTest');
    expect(methods.map((m) => [m.outcome, m.message])).toEqual([['Pass', null]]);
    expect(run.project.schema.sobject('Order__c')!.recordTypes!.find((r) => r.developerName === 'Big')!.id).toBe(derived);
  });
});
