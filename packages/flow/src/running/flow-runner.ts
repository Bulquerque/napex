// Flow runner: the runner of a project's flows, as the order of execution, `Flow.Interview` and `Invocable.Action` call it.

import type { FlowDefinition } from '@napex/schema';
import type { EventFlowRun, FlowInvocation, FlowRunnerPort, InterviewState, NativeContext, NativeClasses, RecordFlowFailure, RecordFlowRun, UnbuiltFlowStart, Value } from '@napex/apex-model';
import type { FlowHost } from './host.ts';
import { interviewTypes, invokeFlow, isLocalNamespace, newInterview, startInterview } from './interview.ts';
import { runEventFlow } from './event-run.ts';
import { runRecordFlows } from './record-run.ts';
import { unbuiltFlowActs } from './unbuilt-start.ts';

export class FlowRunner implements FlowRunnerPort {
  private readonly flows: ReadonlyMap<string, FlowDefinition>;
  private readonly hostOf: (ctx: NativeContext) => FlowHost;
  readonly names: ReadonlySet<string>;
  private readonly namespaces: ReadonlySet<string>;

  constructor(flows: ReadonlyMap<string, FlowDefinition>, hostOf: (ctx: NativeContext) => FlowHost, namespaces: readonly string[] = []) {
    this.flows = flows;
    this.hostOf = hostOf;
    this.names = new Set(flows.keys());
    this.namespaces = new Set(namespaces.map((n) => n.toLowerCase()));
  }

  runRecordFlows(ctx: NativeContext, run: RecordFlowRun): RecordFlowFailure[] {
    return runRecordFlows(this.flows, this.hostOf(ctx), run);
  }

  runEventFlow(ctx: NativeContext, run: EventFlowRun): number[] {
    return runEventFlow(this.flows, this.hostOf(ctx), run);
  }

  unbuiltFlowActs(ctx: NativeContext, start: UnbuiltFlowStart): boolean {
    return unbuiltFlowActs(this.flows, this.hostOf(ctx), start);
  }

  newInterview(ctx: NativeContext, name: string, inputs: Value, namespace = ''): InterviewState | undefined {
    const host = this.hostOf(ctx);
    return isLocalNamespace(host, this.namespaces, namespace) ? newInterview(this.flows, host, name, inputs) : undefined;
  }

  startInterview(ctx: NativeContext, interview: InterviewState): void {
    startInterview(this.flows, this.hostOf(ctx), interview);
  }

  invokeFlow(ctx: NativeContext, name: string, inputs: Value): FlowInvocation | undefined {
    return invokeFlow(this.flows, this.hostOf(ctx), name, inputs);
  }

  interviewTypes(): NativeClasses {
    return interviewTypes(this.flows, (ctx, name, inputs) => this.newInterview(ctx, name, inputs));
  }
}
