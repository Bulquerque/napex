// The limit contexts of a run: what each kind of work counts afresh, and what it goes on counting (cases tests/Tst_FutureLimits, Tst_LimitsAsync, Tst_SvEventLimits).

import type { AsyncKind } from '@napex/apex-model';
import { freshCounts } from './org-run.ts';
import type { OrgRun, Refusal } from './run-state.ts';

type ContextKind = AsyncKind | 'event';
type Counted = 'fresh' | 'inherited';

interface Context {
  readonly maximums: 'sync' | 'async';
  readonly callouts: Counted;
  readonly email: Counted;
  readonly queueableJobs: Counted;
  readonly refusal?: Refusal;
}

const CONTEXTS: Record<ContextKind, Context> = {
  queueable: { maximums: 'async', callouts: 'fresh', email: 'inherited', queueableJobs: 'fresh' },
  future: { maximums: 'async', callouts: 'fresh', email: 'fresh', queueableJobs: 'fresh' },
  batch: { maximums: 'async', callouts: 'fresh', email: 'inherited', queueableJobs: 'inherited' },
  scheduled: { maximums: 'sync', callouts: 'fresh', email: 'inherited', queueableJobs: 'inherited', refusal: 'scheduled' },
  event: { maximums: 'sync', callouts: 'inherited', email: 'inherited', queueableJobs: 'inherited' },
};

function freshStacks({ email, jobs }: OrgRun, context: Context): number[][] {
  return [...(context.email === 'fresh' ? [email.counts] : []), ...(context.queueableJobs === 'fresh' ? [jobs.queueableJobs] : [])];
}

function openCallouts({ callouts }: OrgRun, refusal: Refusal | null): () => void {
  const { counts, pendingDml, savepoint, refusal: outer } = callouts;
  Object.assign(callouts, { counts: [0], pendingDml: false, savepoint: false, refusal });
  return () => void Object.assign(callouts, { counts, pendingDml, savepoint, refusal: outer });
}

export function inLimitContext<T>(run: OrgRun, kind: ContextKind, work: () => T, refusal: Refusal | null = CONTEXTS[kind].refusal ?? null): T {
  const { limits } = run;
  const { maximums, callouts } = CONTEXTS[kind];
  const stacks = freshStacks(run, CONTEXTS[kind]);
  limits.jobs.push({ ...freshCounts(), sync: maximums === 'sync' });
  limits.lastResult = undefined;
  for (const stack of stacks) stack.push(0);
  const closeCallouts = callouts === 'fresh' ? openCallouts(run, refusal) : undefined;
  try {
    return work();
  } finally {
    closeCallouts?.();
    for (const stack of stacks) stack.pop();
    limits.lastResult = undefined;
    limits.jobs.pop();
  }
}

const testStacks = ({ callouts, email, jobs }: OrgRun): number[][] => [callouts.counts, email.counts, jobs.queueableJobs];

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
