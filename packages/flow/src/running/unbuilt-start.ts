// Flow runner: whether a flow Napex does not run would do something for a row, so that the save or the event stops only then: a Process Builder process whose decisions reach an action (cases workflow/016-018).

import { processFact, type FlowDefinition } from '@napex/schema';
import { boolean, ref, type UnbuiltFlowStart } from '@napex/apex-model';
import { activeFlow, compiledFlow, type Flows } from './compile.ts';
import { isWait, type CompiledFlow, type Frame } from './compiled.ts';
import type { FlowHost } from './host.ts';

const PASSED_THROUGH = new Set(['assignments', 'decisions']);

function processFrame(host: FlowHost, flow: CompiledFlow, { row }: UnbuiltFlowStart): Frame {
  const { def } = flow;
  const frame: Frame = { host, flow, slots: new Array(flow.slots).fill(null), record: undefined, prior: undefined, recordWritable: false, recordIsCopy: false };
  const names = [...def.variables.keys()].map((name) => name.toLowerCase());
  const give = (fact: string, record: UnbuiltFlowStart['row']['record'] | undefined) => {
    const slot = names.indexOf((processFact(def, fact) ?? '').toLowerCase());
    if (slot >= 0 && record) frame.slots[slot] = ref(record);
  };
  give('ObjectVariable', row.record);
  give('OldObjectVariable', row.prior);
  for (const slot of flow.outcomes) frame.slots[slot] = boolean(false);
  return frame;
}

function reachesAnAction(def: FlowDefinition, frame: Frame): boolean {
  const seen = new Set<string>();
  for (let step = frame.flow.start; step; ) {
    if (seen.has(step.name) || !PASSED_THROUGH.has(def.elements.get(step.name)?.kind ?? '')) return true;
    seen.add(step.name);
    const next = step.run(frame);
    if (isWait(next)) return true;
    step = next;
  }
  return false;
}

export function unbuiltFlowActs(flows: Flows, host: FlowHost, start: UnbuiltFlowStart): boolean {
  const def = activeFlow(flows, host, start.flow);
  const flow = compiledFlow(flows, def);
  return def.processType !== 'Workflow' || reachesAnAction(def, processFrame(host, flow, start));
}
