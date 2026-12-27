import type { NativeContext } from '@napex/apex-model';
import { describe, expect, it } from 'vitest';
import { fakeFlows, flow, literal, record, reference, to, widget } from './fake-flow-host.ts';

const fact = (name: string, value: string) => `<processMetadataValues><name>${name}</name><value>${value}</value></processMetadataValues>`;
const row = (name: string, value = '') => `<variables><name>${name}</name><dataType>SObject</dataType><isCollection>false</isCollection><isInput>true</isInput><isOutput>false</isOutput><objectType>Widget__c</objectType>${value}</variables>`;
const condition = (left: string, operator: string, right: string) => `<conditions><leftValueReference>${left}</leftValueReference><operator>${operator}</operator><rightValue>${right}</rightValue></conditions>`;
const decision = (name: string, rule: string, conditions: string, next: string, otherwise?: string) =>
  `<decisions><name>${name}</name>${to(otherwise, 'defaultConnector')}<rules><name>${rule}</name><conditionLogic>and</conditionLogic>${conditions}${to(next)}</rules></decisions>`;
const yes = '<booleanValue>true</booleanValue>';
const no = '<booleanValue>false</booleanValue>';

const process = (body: string, first: string) =>
  flow('Notify', `${fact('ObjectVariable', reference('current'))}${fact('OldObjectVariable', reference('old'))}${row('current')}${row('old')}${body}<startElementReference>${first}</startElementReference><recordCreates><name>act</name><object>Task</object></recordCreates>`, 'Workflow');

const acts = (def: ReturnType<typeof flow>, tag: string, prior?: string) =>
  fakeFlows([def]).runner.unbuiltFlowActs({} as NativeContext, { flow: def.name, object: widget, row: { record: record(widget, { Tag__c: tag }), ...(prior !== undefined && { prior: record(widget, { Tag__c: prior }) }) } });

describe('a process acts', () => {
  it('only for a row its decisions lead to an action (case workflow/016)', () => {
    const def = process(decision('one', 'rule', condition('current.Tag__c', 'EqualTo', literal('go')), 'act'), 'one');
    expect(acts(def, 'go')).toBe(true);
    expect(acts(def, 'stay')).toBe(false);
  });

  it('only for a field that changed, which Process Builder writes as a decision of its own', () => {
    const changed = condition('old', 'IsNull', no) + condition('old.Tag__c', 'NotEqualTo', reference('current.Tag__c'));
    const def = process(decision('isChanged', 'wasChanged', changed, 'one', 'one') + decision('one', 'rule', condition('wasChanged', 'EqualTo', yes), 'act'), 'isChanged');
    expect(acts(def, 'new')).toBe(false);
    expect(acts(def, 'new', 'old')).toBe(true);
    expect(acts(def, 'same', 'same')).toBe(false);
  });

  it('reads an outcome no row took as false', () => {
    const def = process(decision('first', 'taken', condition('current.Tag__c', 'EqualTo', literal('go')), 'second', 'second') + decision('second', 'rule', condition('taken', 'EqualTo', no), 'act'), 'first');
    expect(acts(def, 'stay')).toBe(true);
    expect(acts(def, 'go')).toBe(false);
  });
});
