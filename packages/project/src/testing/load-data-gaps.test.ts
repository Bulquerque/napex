import { mkdirSync, mkdtempSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { dirname, join } from 'node:path';
import { afterAll, describe, expect, it } from 'vitest';
import { assembleRun, openProject } from '@napex/project';

const root = mkdtempSync(join(tmpdir(), 'napex-load-data-'));
afterAll(() => rmSync(root, { recursive: true, force: true }));

function write(path: string, text: string): void {
  mkdirSync(dirname(join(root, path)), { recursive: true });
  writeFileSync(join(root, path), text);
}

const xml = (type: string, body: string) => `<?xml version="1.0" encoding="UTF-8"?><${type} xmlns="http://soap.sforce.com/2006/04/metadata">${body}</${type}>`;

function csv(name: string, text: string): void {
  write(`force-app/staticresources/${name}.resource-meta.xml`, xml('StaticResource', '<cacheControl>Private</cacheControl><contentType>text/csv</contentType>'));
  write(`force-app/staticresources/${name}.csv`, text);
}

function field(object: string, name: string, body: string): void {
  write(`force-app/objects/${object}/fields/${name}.field-meta.xml`, xml('CustomField', `<fullName>${name}</fullName><label>${name}</label>${body}`));
}

write('sfdx-project.json', JSON.stringify({ packageDirectories: [{ path: 'force-app' }] }));
write('force-app/objects/Rule__mdt/Rule__mdt.object-meta.xml', xml('CustomObject', '<label>Rule</label><pluralLabel>Rules</pluralLabel>'));
field('Rule__mdt', 'Count__c', '<type>Number</type><precision>18</precision><scale>0</scale>');
field('Rule__mdt', 'For__c', '<type>MetadataRelationship</type><referenceTo>EntityDefinition</referenceTo>');
write('force-app/objects/Strict__mdt/Strict__mdt.object-meta.xml', xml('CustomObject', '<label>Strict</label><pluralLabel>Stricts</pluralLabel>'));
field('Strict__mdt', 'Must__c', '<type>Text</type><length>10</length><required>true</required>');
csv('Decimals', 'DeveloperName,MasterLabel,Count__c\nA,A,3.7\n');
csv('Tiny', 'DeveloperName,MasterLabel,Count__c\nA,A,1e-7\n');
csv('Unknown', 'DeveloperName,MasterLabel,For__c\nA,A,Nope__c\n');
csv('Bare', 'DeveloperName,MasterLabel\nA,A\n');
csv('Twice', 'DeveloperName,MasterLabel\nA,A\nA,B\n');
csv('Gone', 'Name\ngone\n');
write('force-app/triggers/Gone.trigger', "trigger Gone on Account (after insert) { delete [SELECT Id FROM Account WHERE Id IN :Trigger.new AND Name = 'gone']; }");
write(
  'force-app/classes/GapTest.cls',
  `@IsTest public class GapTest {
    @IsTest static void decimals() { Test.loadData(Rule__mdt.SObjectType, 'Decimals'); }
    @IsTest static void gone() { Test.loadData(Account.SObjectType, 'Gone'); }
    @IsTest static void required() { Test.loadData(Strict__mdt.SObjectType, 'Bare'); }
    @IsTest static void tiny() { Test.loadData(Rule__mdt.SObjectType, 'Tiny'); }
    @IsTest static void twice() { Test.loadData(Rule__mdt.SObjectType, 'Twice'); }
    @IsTest static void unknown() { Test.loadData(Rule__mdt.SObjectType, 'Unknown'); }
  }`,
);

describe('Test.loadData', () => {
  it('stops with a Gap at what the org does to a record that is out of the ordinary', () => {
    const { methods } = assembleRun(openProject(root), {}).forClass('GapTest', () => {}).runTests('GapTest');
    expect(methods.map((m) => [m.name, m.notImplemented?.replace(/ \([^)]*\)$/, '')])).toEqual([
      ['decimals', 'not implemented: Test.loadData of Count__c set to a number with more decimals than it has'],
      ['gone', 'not implemented: Test.loadData of a Account record that is gone when the save ends'],
      ['required', 'not implemented: Test.loadData of a Strict__mdt record without the required Must__c'],
      ['tiny', 'not implemented: Test.loadData of Count__c set to a number with more decimals than it has'],
      ['twice', 'not implemented: Test.loadData of a second Rule__mdt record named A'],
      ['unknown', 'not implemented: Test.loadData of For__c set to Nope__c, which is no object of the schema'],
    ]);
  });
});
