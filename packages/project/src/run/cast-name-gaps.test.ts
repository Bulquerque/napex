// The failed casts whose message no org can be matched on: each stops with the class it would name.

import { mkdirSync, mkdtempSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { afterAll, describe, expect, it } from 'vitest';
import { assembleRun, openProject } from '@napex/project';

const root = mkdtempSync(join(tmpdir(), 'napex-cast-name-gaps-'));
afterAll(() => rmSync(root, { recursive: true, force: true }));

const STATIC_ONLY = ['ApexPages', 'Database', 'EventBus', 'Limits', 'Messaging', 'Schema', 'Search', 'System', 'WebServiceCallout'];

mkdirSync(join(root, 'force-app/classes'), { recursive: true });
writeFileSync(join(root, 'sfdx-project.json'), JSON.stringify({ packageDirectories: [{ path: 'force-app' }] }));
writeFileSync(
  join(root, 'force-app/classes/Gaps.cls'),
  `@IsTest private class Gaps {
${STATIC_ONLY.map((name) => `  @IsTest static void to${name}() { Object o = 'a'; Object x = (System.${name}) o; }`).join('\n')}
}
`,
);

const run = assembleRun(openProject(root));
const outcomes = new Map(run.forClass('Gaps', () => {}).runTests('Gaps').methods.map((m) => [m.name.toLowerCase(), m]));

describe('a failed cast to a class of static methods only, where the org prints a Java object and its hash', () => {
  it.each(STATIC_ONLY)('%s stops with the name of the class', (name) => {
    expect(outcomes.get(`to${name}`.toLowerCase())!.notImplemented).toContain(`System.${name}`);
  });
});
