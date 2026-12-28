// The limit contexts of a run: each job, batch transaction, finalizer and event delivery counts afresh, and they differ in their maximums and whether they may call out (cases tests/Tst_JobCounts, Tst_JobCarry, Tst_JobCarryMore, Tst_JobCalloutLimits, Tst_FutureLimits, Tst_LimitsAsync, Tst_SvEventLimits).

import type { AsyncKind } from '@napex/apex-model';
import { MAX_CALLOUTS } from './callouts.ts';
import { freshCounts } from './org-run.ts';
import type { OrgRun, Refusal } from './run-state.ts';

type ContextKind = AsyncKind | 'event';

interface Context {
  readonly maximums: 'sync' | 'async';
  readonly refusal?: Refusal;
  readonly limitWhenRefused?: number;
  readonly leavesWorkPending?: boolean;
}

const CONTEXTS: Record<ContextKind, Context> = {
  queueable: { maximums: 'async', limitWhenRefused: 0 },
  future: { maximums: 'async' },
  batch: { maximums: 'async', limitWhenRefused: 0 },
  scheduled: { maximums: 'sync', refusal: 'scheduled' },
  event: { maximums: 'sync', refusal: 'trigger', leavesWorkPending: true },
};

const freshStacks = ({ email, jobs }: OrgRun): number[][] => [email.counts, jobs.queueableJobs];

function openCallouts({ callouts }: OrgRun, opened: Partial<OrgRun['callouts']>): () => void {
  const { counts, limit, pendingDml, savepoint, refusal } = callouts;
  Object.assign(callouts, opened);
  return () => void Object.assign(callouts, { counts, limit, pendingDml, savepoint, refusal });
}

function openContext(run: OrgRun, sync: boolean, opened: Partial<OrgRun['callouts']>): () => void {
  const { limits } = run;
  const stacks = freshStacks(run);
  limits.jobs.push({ ...freshCounts(), sync });
  for (const stack of stacks) stack.push(0);
  limits.lastResult = undefined;
  const closeCallouts = openCallouts(run, { counts: [0], ...opened });
  return () => {
    closeCallouts();
    limits.lastResult = undefined;
    for (const stack of stacks) stack.pop();
    limits.jobs.pop();
  };
}

function within<T>(close: () => void, work: () => T): T {
  try {
    return work();
  } finally {
    close();
  }
}

export const inBatchTransaction = <T>(run: OrgRun, work: () => T): T => within(openContext(run, false, { pendingDml: false, savepoint: false }), work);

export const inFinalizerContext = <T>(run: OrgRun, work: () => T): T => within(openContext(run, false, { limit: MAX_CALLOUTS, refusal: null }), work);

export function inLimitContext<T>(run: OrgRun, kind: ContextKind, work: () => T, refusal: Refusal | null = CONTEXTS[kind].refusal ?? null): T {
  const { maximums, limitWhenRefused = MAX_CALLOUTS, leavesWorkPending } = CONTEXTS[kind];
  const close = openContext(run, maximums === 'sync', { limit: refusal ? limitWhenRefused : MAX_CALLOUTS, pendingDml: false, savepoint: false, refusal });
  try {
    return work();
  } finally {
    const { pendingDml, savepoint } = run.callouts;
    close();
    if (leavesWorkPending) {
      run.callouts.pendingDml ||= pendingDml;
      run.callouts.savepoint ||= savepoint;
    }
  }
}

const testStacks = (run: OrgRun): number[][] => [run.callouts.counts, ...freshStacks(run)];

const allowCallouts = ({ callouts }: OrgRun): void => void Object.assign(callouts, { pendingDml: false, savepoint: false });

export function openTestContext(run: OrgRun): void {
  run.limits.lastResult = undefined;
  run.limits.contexts.push(freshCounts());
  for (const stack of testStacks(run)) stack.push(0);
  allowCallouts(run);
}

export function closeTestContext(run: OrgRun): void {
  run.limits.lastResult = undefined;
  for (const stack of [run.limits.contexts, ...testStacks(run)]) if (stack.length > 1) stack.pop();
  allowCallouts(run);
}
