// Flow runner: the state of one run of a compiled flow, for a record-triggered flow, an Apex start and a subflow alike: how it is made, and the outputs it hands back.

import type { FlowVariable } from '@napex/schema';
import { asString, type ApexObject, type Value } from '@napex/apex-model';
import { itemsOf } from '../resources/collections.ts';
import type { CompiledFlow, Frame } from './compiled.ts';
import type { FlowHost } from './host.ts';
import { startVariables } from './variable-start.ts';

export interface FrameStart {
  record?: ApexObject;
  prior?: ApexObject;
  recordWritable?: boolean;
  recordIsCopy?: boolean;
  onEvent?: true;
}

export function newFrame(host: FlowHost, flow: CompiledFlow, start: FrameStart = {}, inputs?: ReadonlyMap<string, Value>): Frame {
  const frame: Frame = { host, flow, slots: new Array(flow.slots).fill(null), record: start.record, prior: start.prior, recordWritable: start.recordWritable ?? false, recordIsCopy: start.recordIsCopy ?? false, ...(start.onEvent && { onEvent: true as const }) };
  startVariables(frame, inputs);
  return frame;
}

export function interviewFrame(host: FlowHost, flow: CompiledFlow, inputs: ReadonlyMap<string, Value>, caller?: Frame): Frame {
  return newFrame(host, flow, caller?.onEvent ? { onEvent: true } : {}, inputs);
}

export function declaredOutputs(frame: Frame): Map<string, Value> {
  const variables = [...frame.flow.def.variables.values()];
  return new Map(variables.flatMap((v, i): [string, Value][] => (v.isOutput ? [[v.name, handedOut(frame, v, frame.slots[i]!)]] : [])));
}

function handedOut(frame: Frame, v: FlowVariable, value: Value): Value {
  if (v.dataType !== 'String') return value;
  return v.isCollection && value !== null ? frame.host.textList(itemsOf(value).map(asString)) : asString(value);
}

export function outputsOf(frame: Frame): Map<string, Value> {
  return new Map([...declaredOutputs(frame)].map(([name, value]) => [name.toLowerCase(), value]));
}
