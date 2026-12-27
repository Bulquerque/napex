import { chmodSync, existsSync } from 'node:fs';
import { join } from 'node:path';
import { describe, expect, it } from 'vitest';
import { folderWith, git, runScript, write } from '../repo-script.ts';

const FAKE_NAPEX = `#!/bin/sh
echo "$@" >> asked
cat answer.json
exit 1
`;

type Methods = Record<string, 'Pass' | 'Fail'>;

const report = (classes: Record<string, Methods>) =>
  JSON.stringify({ classes: Object.entries(classes).map(([className, methods]) => ({ className, status: Object.keys(methods).length ? 'fail' : 'compile-error', methods: Object.entries(methods).map(([name, outcome]) => ({ name, outcome })) })) });

function published(files: Record<string, string>) {
  const origin = folderWith(files);
  git(origin, 'add', '.');
  git(origin, 'commit', '--quiet', '-m', 'one');
  return { repo: `file://${origin}`, commit: git(origin, 'rev-parse', 'HEAD').trim() };
}

function suites(extra: object = {}) {
  const lib = published({ 'answer.json': report({ A_Test: { saves: 'Pass', reads: 'Fail' }, B_Test: {} }) });
  const base = published({ 'src/readme.md': 'x' });
  const root = folderWith({
    'bin/napex': FAKE_NAPEX,
    'packages/conformance/cases/dml/001.apex': '',
    'scripts/suites.json': JSON.stringify({ milestones: { 1: 'First' }, suites: { lib: { ...lib, milestone: 1, folder: 'src', sources: ['ns=../base/src'], ...extra } }, packages: { base } }),
  });
  chmodSync(join(root, 'bin/napex'), 0o755);
  const clones = folderWith({});
  return {
    root,
    clones,
    run: (...flags: string[]) => runScript('suites.mjs', '--folder', clones, ...flags, '--root', root),
    answer: (classes: Record<string, Methods>) => write(clones, { 'lib/answer.json': report(classes) }),
    baseline: () => runScript('suites.mjs', '--root', root).read('scripts/suites-baseline.json'),
  };
}

describe.skipIf(process.platform === 'win32')('the suites (skipped on Windows, which cannot start bin/napex)', () => {
  it('clones a suite with the packages it builds on, and records what is left of it', () => {
    const s = suites();
    const r = s.run('--fetch', '--update');
    expect(r.stdout).toContain('1. First: 1 tests left');
    expect(r.stdout).toContain('lib: 1 of 2, 1 classes do not run');
    expect(r.status).toBe(0);
    expect(existsSync(join(s.clones, 'base/src'))).toBe(true);
    expect(existsSync(join(s.clones, 'lib/sfdx-project.json'))).toBe(true);
    expect(JSON.parse(s.baseline())).toEqual({ lib: { total: 2, pass: 1, open: { A_Test: ['reads'], B_Test: 'does not run' } } });
  });

  it('fails on a lost test and leaves the baseline as it is, whatever else is gained', () => {
    const s = suites();
    s.run('--fetch', '--update');
    const before = s.baseline();
    s.answer({ A_Test: { saves: 'Fail', reads: 'Pass' }, B_Test: { runs: 'Pass' } });
    const r = s.run('--update');
    expect(r.stdout).toContain('LOST A_Test.saves');
    expect(r.status).toBe(1);
    expect(s.baseline()).toBe(before);
  });

  it('counts a class that stopped running and a test that is gone as lost', () => {
    const s = suites();
    s.run('--fetch', '--update');
    s.answer({ A_Test: {}, B_Test: {} });
    expect(s.run().stdout).toContain('LOST A_Test (does not run)');
    s.answer({ A_Test: { reads: 'Fail' }, B_Test: {} });
    expect(s.run().status).toBe(1);
  });

  it('calls a suite green when all of it passes, and asks for an update', () => {
    const s = suites();
    s.run('--fetch', '--update');
    s.answer({ A_Test: { saves: 'Pass', reads: 'Pass' }, B_Test: { runs: 'Pass' } });
    const r = s.run();
    expect(r.stdout).toContain('green lib: 3 of 3 (was 1)');
    expect(r.stdout).toContain('run again with --update');
    expect(r.status).toBe(0);
  });

  it('leaves out a test that a recording shows failing in an org, and refuses one without a recording', () => {
    expect(suites({ failsInOrg: { 'A_Test.reads': 'dml/001.apex' } }).run('--fetch').stdout).toContain('lib: 1 of 1');
    const r = suites({ failsInOrg: { 'A_Test.reads': 'dml/002.apex' } }).run('--fetch');
    expect(r.stderr).toContain('no recording dml/002.apex');
    expect(r.status).toBe(2);
  });

  it('refuses a result that mixes two versions of Napex', () => {
    const s = suites();
    write(s.root, { 'packages/cli/src/main.ts': 'one', 'bin/napex': `${FAKE_NAPEX.replace('exit 1', `echo two > ${s.root}/packages/cli/src/main.ts\nexit 1`)}` });
    const r = s.run('--fetch', '--update');
    expect(r.stderr).toContain('Napex changed while the suites ran');
    expect(r.status).toBe(1);
    expect(existsSync(join(s.root, 'scripts/suites-baseline.json'))).toBe(false);
  });

  it('refuses a missing clone and a clone on another commit', () => {
    const s = suites();
    expect(s.run().stderr).toContain('add --fetch');
    s.run('--fetch');
    git(join(s.clones, 'lib'), 'commit', '--quiet', '--allow-empty', '-m', 'two');
    const r = s.run('--fetch');
    expect(r.stderr).toMatch(/lib at .* is on /);
    expect(r.status).toBe(2);
  });
});
