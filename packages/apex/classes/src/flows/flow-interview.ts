// Flow.Interview: starting an autolaunched flow from Apex (cases core/035, core/208): createInterview, start, getVariableValue. The classes Flow.Interview.<Name> of the project's flows come from the Flow runner.

import { programOf } from '@napex/apex-model/host';
import { ApexException, NotImplementedError, datetimeOfDate, defineNativeClasses, ref, type InterviewState, type NativeContext, type Value } from '@napex/apex-model';

const stateOf = (self: Value): InterviewState => (self as { v: { native: InterviewState } }).v.native;

export const runnerOf = (ctx: NativeContext) => {
  const runner = programOf(ctx).flowRunner();
  if (!runner) throw new NotImplementedError('Flow.Interview in a run given no flows', ctx.loc);
  return runner;
};

const required = (ctx: NativeContext, value: Value, parameter: string): void => {
  if (value === null) throw new ApexException('System.NullPointerException', `Argument ${parameter} cannot be null`);
};

function createInterview(ctx: NativeContext, namespace: Value, name: Value, inputs: Value): Value {
  required(ctx, name, 'flowName');
  const prefix = namespace === null ? '' : ctx.toString(namespace);
  const text = ctx.toString(name);
  const state = runnerOf(ctx).newInterview(ctx, text, inputs, prefix);
  if (!state) throw new ApexException('System.TypeException', `Invalid type: ${prefix && `${prefix}.`}${text}`);
  required(ctx, inputs, 'initialValues');
  return ref({ type: { name: 'Flow.Interview', args: [] }, fields: new Map(), native: state });
}

export const flowInterviewClasses = defineNativeClasses({
  name: 'apex-classes/flow-interview',
  register(r) {
    r.defineClass('Flow.Interview', {
      namespace: 'System',
      statics: {
        createInterview: [
          { params: ['String', 'Map<String,Object>'], returns: 'Flow.Interview', impl: (ctx, [name = null, inputs = null]) => createInterview(ctx, null, name, inputs) },
          { params: ['String', 'String', 'Map<String,Object>'], returns: 'Flow.Interview', impl: (ctx, [namespace = null, name = null, inputs = null]) => createInterview(ctx, namespace, name, inputs) },
        ],
      },
      instance: {
        start: { params: [], returns: 'void', impl: (ctx, self) => runnerOf(ctx).startInterview(ctx, stateOf(self)) },
        getVariableValue: {
          params: ['String'],
          returns: 'Object',
          impl: (ctx, self, [name = null]): Value => {
            const outputs = stateOf(self).outputs;
            if (!outputs) throw new ApexException('System.FlowException', 'Interview not started');
            const value = name === null ? null : outputs.get(ctx.toString(name).toLowerCase()) ?? null;
            return datetimeOfDate(value) ?? value;
          },
        },
      },
    });
  },
});
