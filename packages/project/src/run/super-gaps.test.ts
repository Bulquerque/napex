// The calls through super no org can answer: each stops with the feature's name.

import { mkdirSync, mkdtempSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { afterAll, describe, expect, it } from 'vitest';
import { assembleRun, openProject } from '@napex/project';

const root = mkdtempSync(join(tmpdir(), 'napex-super-gaps-'));
afterAll(() => rmSync(root, { recursive: true, force: true }));

mkdirSync(join(root, 'force-app/classes'), { recursive: true });
writeFileSync(join(root, 'sfdx-project.json'), JSON.stringify({ packageDirectories: [{ path: 'force-app' }] }));
const write = (name: string, text: string) => writeFileSync(join(root, `force-app/classes/${name}.cls`), text);
write('DirectException', `public class DirectException extends Exception { public override String toString() { return super.toString(); } }`);
write('MiddleException', `public virtual class MiddleException extends Exception { public virtual override String toString() { return 'middle'; } public String describe() { return 'd'; } }`);
write('LeafException', `public class LeafException extends MiddleException { public override String toString() { return super.toString(); } }`);
write(
  'Gaps',
  `@IsTest private class Gaps {
  @IsTest static void direct() { new DirectException('m').toString(); }
  @IsTest static void belowAProjectClass() { new LeafException('m').toString(); }
  @IsTest static void debugged() { System.debug(new DirectException('m')); }
}
`,
);

const run = assembleRun(openProject(root));
const outcomes = new Map(run.forClass('Gaps', () => {}).runTests('Gaps').methods.map((m) => [m.name.toLowerCase(), m]));

describe("super.toString() in an exception class's toString(), where the org fails with an internal error", () => {
  it.each(['direct', 'belowAProjectClass', 'debugged'])('%s stops with the name of the feature', (name) => {
    expect(outcomes.get(name.toLowerCase())!.notImplemented).toContain("super.toString() in an exception class's toString()");
  });
});
