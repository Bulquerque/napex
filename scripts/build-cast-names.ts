// Writes packages/apex/interpreter/src/types/recorded-cast-names.ts from the recordings: `node --experimental-transform-types scripts/build-cast-names.ts`.
import { writeFileSync } from 'node:fs';
import { castNamesSource } from '../packages/conformance/src/cast-names.ts';

writeFileSync(new URL('../packages/apex/interpreter/src/types/recorded-cast-names.ts', import.meta.url), castNamesSource());
