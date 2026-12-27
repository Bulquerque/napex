import { mkdirSync, mkdtempSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { dirname, join } from 'node:path';
import { describe, expect, it } from 'vitest';
import { diskTree, layerFolders, schemaFromSource } from '../index.ts';

const XMLNS = 'xmlns="http://soap.sforce.com/2006/04/metadata"';

function source(files: Record<string, string>, namespace?: string) {
  const root = mkdtempSync(join(tmpdir(), 'napex-unbuilt-'));
  for (const [path, body] of Object.entries(files)) {
    mkdirSync(dirname(join(root, path)), { recursive: true });
    writeFileSync(join(root, path), body);
  }
  return schemaFromSource(diskTree(root), namespace);
}

const objectNamed = (read: ReturnType<typeof source>, name: string) => read.objects.find((o) => o.name === name);

const entry = '<ruleEntry><criteriaItems><field>Case.Subject</field><operation>equals</operation><value>x</value></criteriaItems></ruleEntry>';
const rules = (root: string, tag: string, active: boolean) => `<${root} ${XMLNS}><${tag}><fullName>Route</fullName><active>${active}</active>${entry}<ruleEntry><formula>true</formula></ruleEntry></${tag}><${tag}><fullName>Old</fullName><active>false</active></${tag}></${root}>`;
const read = { name: 'Route', entries: [{ items: [{ field: 'Case.Subject', operation: 'equals', value: 'x' }] }, { formula: 'true' }] };

const fact = (name: string, value: string) => `<processMetadataValues><name>${name}</name><value><stringValue>${value}</stringValue></value></processMetadataValues>`;
const process = (status: string, trigger = 'onAllChanges') => `<Flow ${XMLNS}>${fact('ObjectType', 'Case')}${fact('TriggerType', trigger)}<processType>Workflow</processType><status>${status}</status></Flow>`;
const eventFlow = `<Flow ${XMLNS}><processType>AutoLaunchedFlow</processType><start><object>Ping__e</object><triggerType>PlatformEvent</triggerType></start><status>Active</status></Flow>`;
const eventProcess = `<Flow ${XMLNS}><processType>CustomEvent</processType><waits><name>w</name><waitEvents><name>e</name><eventType>Ping__e</eventType></waitEvents></waits><status>Active</status></Flow>`;

describe('the automations Napex does not run, read from source', () => {
  it.each([
    ['assignmentRules', 'AssignmentRules', 'assignmentRule'],
    ['autoResponseRules', 'AutoResponseRules', 'autoResponseRule'],
    ['escalationRules', 'EscalationRules', 'escalationRule'],
  ] as const)('%s: the active ones, with the criteria of each entry', (kind, root, tag) => {
    expect(objectNamed(source({ [`${kind}/Case.${kind}-meta.xml`]: rules(root, tag, true) }), 'Case')?.[kind]).toEqual([read]);
    expect(objectNamed(source({ [`${kind}/Case.${kind}`]: rules(root, tag, true) }), 'Case')?.[kind]).toEqual([read]);
    expect(objectNamed(source({ [`${kind}/Case.${kind}-meta.xml`]: rules(root, tag, false) }), 'Case')).toBeUndefined();
  });

  it('entitlement processes: the active ones of their object', () => {
    const of = (active: boolean) => source({ 'entitlementProcesses/gold.entitlementProcess-meta.xml': `<EntitlementProcess ${XMLNS}><SObjectType>Case</SObjectType><active>${active}</active><name>Gold</name></EntitlementProcess>` });
    expect(objectNamed(of(true), 'Case')?.entitlementProcesses).toEqual([{ name: 'Gold' }]);
    expect(objectNamed(of(false), 'Case')).toBeUndefined();
  });

  it('processes: the active ones, whatever the case of the status, and which run only for a new record', () => {
    const of = (status: string, trigger?: string) => objectNamed(source({ 'flows/P.flow-meta.xml': process(status, trigger) }), 'Case')?.processes;
    expect(of('Active')).toEqual([{ name: 'P' }]);
    expect(of('ACTIVE', 'onCreateOnly')).toEqual([{ name: 'P', createOnly: true }]);
    expect(of('Draft')).toBeUndefined();
  });

  it('event-triggered flows and processes sit on their event', () => {
    const found = source({ 'flows/F.flow-meta.xml': eventFlow, 'flows/P.flow-meta.xml': eventProcess });
    expect(objectNamed(found, 'Ping__e')).toMatchObject({ eventFlows: [{ name: 'F' }], eventProcesses: [{ name: 'P' }] });
  });

  it('an event-triggered flow says when it runs as the default workflow user', () => {
    const found = source({ 'flows/F.flow-meta.xml': eventFlow.replace('<start>', '<start><flowRunAsUser>DefaultWorkflowUser</flowRunAsUser>') });
    expect(objectNamed(found, 'Ping__e')?.eventFlows).toEqual([{ name: 'F', asWorkflowUser: true }]);
  });

  it('a later folder that turns one off takes it away', () => {
    const file = 'assignmentRules/Case.assignmentRules-meta.xml';
    const layered = layerFolders([source({ [file]: rules('AssignmentRules', 'assignmentRule', true), 'flows/P.flow-meta.xml': process('Active') }), source({ [file]: rules('AssignmentRules', 'assignmentRule', false), 'flows/P.flow-meta.xml': process('Obsolete') })]);
    expect(layered.objects.get('case')).not.toHaveProperty('assignmentRules');
    expect(layered.objects.get('case')).not.toHaveProperty('processes');
  });
});
