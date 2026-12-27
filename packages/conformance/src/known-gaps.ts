// How a case that does not match its recording is listed in `known-gaps.json`, which `npm run check:conformance` holds it to.

import { join } from 'node:path';
import { CASES_DIR, readJson, type Outcome } from './case.ts';

type Reported = Pick<Outcome, 'status'> & { feature?: string; diff?: string[] };

export function listedAs({ status, feature, diff }: Reported): string {
  if (feature) return `${status}: ${feature}`;
  return diff?.[0]?.startsWith('crashed:') ? 'crashed' : status;
}

export const isKnownGap = (o: Outcome, known: Record<string, string>): boolean => o.status !== 'pass' && known[o.id] === listedAs(o);

export const knownGaps = (): Record<string, string> => readJson(join(CASES_DIR, '..', 'known-gaps.json')) ?? {};
