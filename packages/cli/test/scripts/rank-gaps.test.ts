import { chmodSync } from 'node:fs';
import { join } from 'node:path';
import { describe, expect, it } from 'vitest';
import { folderWith, runScript } from '../repo-script.ts';

const FAKE_NAPEX = `#!/bin/sh
if [ -f broken ]; then echo "napex: no such folder" >&2; exit 2; fi
cat answer.json
exit 1
`;

const answer = (...missing: [feature: string, direct: number, reached: number][]) => JSON.stringify({ missing: missing.map(([feature, direct, reached]) => ({ feature, direct, reached })) });

function rank(files: Record<string, string>, ...flags: string[]) {
  const root = folderWith({ 'bin/napex': FAKE_NAPEX });
  chmodSync(join(root, 'bin/napex'), 0o755);
  return runScript('rank-gaps.mjs', folderWith(files), ...flags, '--root', root);
}

describe.skipIf(process.platform === 'win32')('rank-gaps', () => {
  it('ranks classes by the test classes that use them, counting a project once for each class', () => {
    const { status, stdout } = rank(
      {
        'one/sfdx-project.json': '{}',
        'one/answer.json': answer(['Limits.getA', 2, 9], ['Network.getLoginUrl', 5, 6], ['Network.getLogoutUrl', 5, 6]),
        'two/sfdx-project.json': '{}',
        'two/answer.json': answer(['Limits.getB(2 arguments)', 4, 4], ['new ConnectApi.Named', 1, 1]),
        'no-project/readme.md': '',
      },
      '--json',
    );
    expect(status).toBe(0);
    expect(JSON.parse(stdout)).toEqual({
      projects: 2,
      skipped: [],
      ranked: [
        { owner: 'Limits', direct: 6, reached: 13, projects: ['one', 'two'], features: ['Limits.getA', 'Limits.getB(2 arguments)'] },
        { owner: 'Network', direct: 5, reached: 6, projects: ['one'], features: ['Network.getLoginUrl', 'Network.getLogoutUrl'] },
        { owner: 'ConnectApi.Named', direct: 1, reached: 1, projects: ['two'], features: ['new ConnectApi.Named'] },
      ],
    });
  });

  it('names a project it cannot open and ranks the others', () => {
    const { status, stdout, stderr } = rank({ 'bad/sfdx-project.json': '{}', 'bad/broken': '', 'good/sfdx-project.json': '{}', 'good/answer.json': answer(['Limits.getA', 1, 1]) });
    expect(status).toBe(0);
    expect(stdout).toContain('1\t1\t1\tLimits\tLimits.getA');
    expect(stderr).toContain('skipped bad: napex: no such folder');
  });

  it('fails when no project could be read', () => {
    expect(rank({ 'bad/sfdx-project.json': '{}', 'bad/broken': '' }).status).toBe(1);
  });
});
