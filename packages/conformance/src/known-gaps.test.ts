import { describe, expect, it } from 'vitest';
import type { Outcome } from './case.ts';
import { isKnownGap } from './known-gaps.ts';

const known = { 'dml/001.apex': 'not-implemented: upsert', 'dml/002.apex': 'fail', 'dml/003.apex': 'crashed' };
const at = { ms: 1, shown: { debug: [] } };

describe('a known gap', () => {
  it.each<[string, Outcome, boolean]>([
    ['the Gap that is listed', { ...at, id: 'dml/001.apex', status: 'not-implemented', feature: 'upsert' }, true],
    ['another Gap', { ...at, id: 'dml/001.apex', status: 'not-implemented', feature: 'merge' }, false],
    ['a listed wrong answer', { ...at, id: 'dml/002.apex', status: 'fail', diff: ['expected 1, got 2'] }, true],
    ['a wrong answer that now crashes', { ...at, id: 'dml/002.apex', status: 'fail', diff: ['crashed: boom'] }, false],
    ['a listed crash', { ...at, id: 'dml/003.apex', status: 'fail', diff: ['crashed: boom'] }, true],
    ['a case that is not listed', { ...at, id: 'dml/004.apex', status: 'fail', diff: ['expected 1, got 2'] }, false],
    ['a listed case that passes', { ...at, id: 'dml/002.apex', status: 'pass' }, false],
  ])('%s', (_, outcome, expected) => {
    expect(isKnownGap(outcome, known)).toBe(expected);
  });
});
