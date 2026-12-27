// The flows a save or an event starts, from flow definitions: the active before-save, after-save and before-delete flows of an object and the saves each runs on, its Process Builder processes, and the flows of a platform event (docs/explanation/design/saves.md).

import { processFact, type FlowDefinition } from './flow-definitions.ts';
import type { EventFlow, Process, RecordFlow } from '@napex/apex-model';
import { qualify } from '../layering/namespace.ts';
import { childText, childrenNamed } from '../source/xml.ts';
import { byName } from './rules.ts';

const PHASES: Record<string, RecordFlow['phase']> = { RecordBeforeSave: 'before', RecordBeforeDelete: 'before', RecordAfterSave: 'after' };
const EVENTS: Record<string, RecordFlow['on']> = { Create: ['insert'], Update: ['update'], CreateAndUpdate: ['insert', 'update'], Delete: ['delete'] };

export function recordFlowsOf(definitions: ReadonlyMap<string, FlowDefinition>, namespace?: string): Map<string, RecordFlow[]> {
  const out = new Map<string, RecordFlow[]>();
  for (const flow of definitions.values()) {
    if (flow.status !== 'Active') continue;
    const { start } = flow;
    const phase = PHASES[start.triggerType ?? ''];
    if (!phase || !start.object) continue;
    const on = start.triggerType === 'RecordBeforeDelete' ? ['delete' as const] : EVENTS[start.recordTriggerType ?? ''];
    if (!on) continue;
    const key = qualify(namespace, start.object);
    out.set(key, byName([...(out.get(key) ?? []), { name: flow.name, phase, on }]));
  }
  return out;
}

const isActive = (flow: FlowDefinition): boolean => flow.status.toLowerCase() === 'active';

const under = <T extends { name: string }>(found: readonly { object: string; item: T }[], namespace?: string): Map<string, T[]> => {
  const out = new Map<string, T[]>();
  for (const { object, item } of found) {
    const key = qualify(namespace, object);
    out.set(key, byName([...(out.get(key) ?? []), item]));
  }
  return out;
};

export function processesOf(definitions: ReadonlyMap<string, FlowDefinition>, namespace?: string): Map<string, Process[]> {
  const found = [...definitions.values()].flatMap((flow) => {
    const object = processFact(flow, 'ObjectType');
    if (flow.processType !== 'Workflow' || !isActive(flow) || !object) return [];
    return [{ object, item: { name: flow.name, ...(processFact(flow, 'TriggerType') === 'onCreateOnly' && { createOnly: true as const }) } }];
  });
  return under(found, namespace);
}

const onEvents = <T extends { name: string }>(definitions: ReadonlyMap<string, FlowDefinition>, eventsOf: (flow: FlowDefinition) => readonly string[], itemOf: (flow: FlowDefinition) => T, namespace?: string): Map<string, T[]> =>
  under([...definitions.values()].filter(isActive).flatMap((flow) => [...new Set(eventsOf(flow))].filter((e) => /__e$/i.test(e)).map((object) => ({ object, item: itemOf(flow) }))), namespace);

const waitedFor = (flow: FlowDefinition): string[] => childrenNamed(flow.node, 'waits').flatMap((w) => childrenNamed(w, 'waitEvents').flatMap((e) => childText(e, 'eventType') ?? []));

export const eventProcessesOf = (definitions: ReadonlyMap<string, FlowDefinition>, namespace?: string): Map<string, Process[]> =>
  onEvents(definitions, (flow) => (flow.processType === 'CustomEvent' ? waitedFor(flow) : []), ({ name }) => ({ name }), namespace);

export const eventFlowsOf = (definitions: ReadonlyMap<string, FlowDefinition>, namespace?: string): Map<string, EventFlow[]> =>
  onEvents(
    definitions,
    ({ processType, start }) => (processType !== 'CustomEvent' && start.triggerType === 'PlatformEvent' && start.object ? [start.object] : []),
    ({ name, start }) => ({ name, ...(childText(start.node, 'flowRunAsUser') === 'DefaultWorkflowUser' && { asWorkflowUser: true as const }) }),
    namespace,
  );
