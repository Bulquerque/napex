// Flow runner: running the flow a platform event triggers over the events of one batch, and which of them fail it (cases events/Tst_EventFlow).

import { NotImplementedError, type EventFlowRun } from '@napex/apex-model';
import { activeFlow, compiledFlow, type Flows } from './compile.ts';
import { newFrame } from './frame.ts';
import type { FlowHost } from './host.ts';
import { advance } from './scheduler.ts';

export function runEventFlow(flows: Flows, host: FlowHost, { flow: name, events }: EventFlowRun): number[] {
  const flow = compiledFlow(flows, activeFlow(flows, host, name));
  if (flow.entry) throw new NotImplementedError(`flow ${name}: entry conditions on a platform event, which the org refuses to deploy`, host.loc);
  const frames = events.map((record) => newFrame(host, flow, { record, onEvent: true }));
  const failed = new Set(advance(frames, flow).map(({ frame }) => frame));
  if (frames.some((frame) => frame.customErrors?.size)) throw new NotImplementedError(`flow ${name}: a custom error in a flow a platform event triggers`, host.loc);
  return frames.flatMap((frame, i) => (failed.has(frame) ? [i] : []));
}
