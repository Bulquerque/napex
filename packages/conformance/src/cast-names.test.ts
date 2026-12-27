// The interpreter's list of cast names holds what the recordings print and nothing else.

import { readFileSync } from 'node:fs';
import { expect, it } from 'vitest';
import { castNamesSource } from './cast-names.ts';

it('the list of cast names is the one the recordings give (node --experimental-transform-types scripts/build-cast-names.ts)', () => {
  expect(readFileSync(new URL('../../apex/interpreter/src/types/recorded-cast-names.ts', import.meta.url), 'utf8')).toBe(castNamesSource());
});
