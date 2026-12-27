import { describe, expect, it } from 'vitest';
import { callOut, calloutsMade, closeTestContext, countDml, countOf, countQueueable, createOrgRun, emailInvocations, inLimitContext, markDml, maximumOf, openTestContext, type OrgRun, queueableJobsAdded } from '../index.ts';
import { fakeOrgHost } from '../../../test/org-host.ts';

const loc = { file: 'T.cls', line: 1, col: 1 };

const counted = (run: OrgRun) => ({ dml: countOf(run, 'dmlStatements'), callouts: calloutsMade(run), email: emailInvocations(run), queueables: queueableJobsAdded(run) });

function use(run: OrgRun): void {
  callOut(run, loc);
  countDml(run, 1, loc);
  countQueueable(run);
  run.email.counts[run.email.counts.length - 1]!++;
}

function usedRun(): OrgRun {
  const run = createOrgRun(fakeOrgHost());
  use(run);
  return run;
}

const USED = { dml: 1, callouts: 1, email: 1, queueables: 1 };

describe('a limit context', () => {
  it.each([
    { kind: 'queueable', opens: { dml: 0, callouts: 0, email: 1, queueables: 0 }, queries: 200 },
    { kind: 'future', opens: { dml: 0, callouts: 0, email: 0, queueables: 0 }, queries: 200 },
    { kind: 'batch', opens: { dml: 0, callouts: 0, email: 1, queueables: 1 }, queries: 200 },
    { kind: 'scheduled', opens: { dml: 0, callouts: 0, email: 1, queueables: 1 }, queries: 100 },
    { kind: 'event', opens: { dml: 0, callouts: 1, email: 1, queueables: 1 }, queries: 100 },
  ] as const)('of a $kind counts $opens at its start', ({ kind, opens, queries }) => {
    const run = usedRun();
    inLimitContext(run, kind, () => {
      expect(counted(run)).toEqual(opens);
      expect(maximumOf(run, 'queries')).toBe(queries);
    });
    expect(counted(run)).toEqual(USED);
  });

  it('of Test.startTest counts everything afresh until Test.stopTest', () => {
    const run = usedRun();
    openTestContext(run);
    expect(counted(run)).toEqual({ dml: 0, callouts: 0, email: 0, queueables: 0 });
    use(run);
    closeTestContext(run);
    expect(counted(run)).toEqual(USED);
  });

  it('of a job gives back the counts and the pending DML it found, also when the job throws', () => {
    const run = usedRun();
    markDml(run);
    const job = () =>
      inLimitContext(run, 'future', () => {
        use(run);
        throw new Error('job threw');
      });
    expect(job).toThrow('job threw');
    expect(counted(run)).toEqual(USED);
    expect(() => callOut(run, loc)).toThrow('You have uncommitted work pending');
  });

  it('of a test leaves no pending DML at either end', () => {
    const run = usedRun();
    markDml(run);
    openTestContext(run);
    callOut(run, loc);
    markDml(run);
    closeTestContext(run);
    callOut(run, loc);
    expect(calloutsMade(run)).toBe(2);
  });
});
