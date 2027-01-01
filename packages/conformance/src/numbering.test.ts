import { mkdirSync, mkdtempSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { describe, expect, it } from 'vitest';
import { CASES_DIR, newCase, nextNumber, numberingProblems, readUiCase } from '@napex/conformance';

const REPO_ROOT = join(CASES_DIR, '..', '..', '..');

function casesWith(files: Record<string, string>): string {
  const root = mkdtempSync(join(tmpdir(), 'sb-cases-'));
  for (const [path, text] of Object.entries(files)) {
    mkdirSync(join(root, 'cases', path.split('/')[0]!), { recursive: true });
    writeFileSync(join(root, 'cases', path), text);
  }
  writeFileSync(join(root, 'known-gaps.json'), '{}');
  return join(root, 'cases');
}

describe('the numbers of the conformance cases', () => {
  it('are unique in each area, and every reference to a case names one that exists', () => {
    expect(numberingProblems(CASES_DIR, REPO_ROOT)).toEqual([]);
  });

  it('name both files of a clash', () => {
    const cases = casesWith({ 'dml/001-one.apex': '', 'dml/001-two.apex': '', 'dml/002-three.apex': '' });
    expect(numberingProblems(cases, join(cases, '..'))).toEqual([expect.stringContaining('dml/001-one.apex and dml/001-two.apex')]);
  });

  it('cover the UI API cases, whose stub is a request', () => {
    const cases = casesWith({ 'uiapi/001-one.uiapi.json': '{}', 'uiapi/001-two.uiapi.json': '{}', 'uiapi/002-three.uiapi.json': '{}' });
    expect(numberingProblems(cases, join(cases, '..'))).toEqual([expect.stringContaining('uiapi/001-one.uiapi.json and uiapi/001-two.uiapi.json')]);
    expect(newCase(cases, 'uiapi', 'a-read')).toBe('uiapi/003-a-read.uiapi.json');
    expect(readUiCase(join(cases, 'uiapi/003-a-read.uiapi.json'))).toMatchObject({ about: expect.any(String), request: { adapter: 'lightning/uiRecordApi.getRecord' } });
  });

  it('find the next number after four-digit cases, ignoring their recordings', () => {
    const cases = casesWith({ 'dml/999-last.apex': '', 'dml/1213-one.apex': '', 'dml/1213-one.expected.json': '{}', 'dml/9999-not-a-stub.coverage.json': '{}' });
    expect(nextNumber(cases, 'dml')).toBe('1214');
    expect(newCase(cases, 'dml', 'new-case')).toBe('dml/1214-new-case.apex');
    expect(nextNumber(cases, 'dml')).toBe('1215');
    expect(numberingProblems(cases, join(cases, '..'))).toEqual([]);
  });

  it('read four-digit citations whole, including ranges and clashes', () => {
    const cases = casesWith({ 'dml/999-last.apex': '', 'dml/1213-one.apex': '', 'dml/1213-two.apex': '' });
    const root = join(cases, '..');
    mkdirSync(join(root, 'docs'));
    const cite = (n: string) => 'case' + ' dml/' + n;
    writeFileSync(join(root, 'docs', 'test.md'), `See ${cite('1213')}, cases${' dml/999-1214'} and ${cite('1234')}.`);
    expect(numberingProblems(cases, root)).toEqual([
      expect.stringContaining('dml/1213-one.apex and dml/1213-two.apex'),
      expect.stringContaining('cites ' + cite('1214')),
      expect.stringContaining('cites ' + cite('1234')),
    ]);
  });

  it('give the next free number, and write the stub of a new case', () => {
    const cases = casesWith({ 'dml/001-one.apex': '', 'dml/007-seven.apex': '' });
    expect(nextNumber(cases, 'dml')).toBe('008');
    expect(newCase(cases, 'dml', 'a-new-case')).toBe('dml/008-a-new-case.apex');
    expect(nextNumber(cases, 'dml')).toBe('009');
    expect(() => newCase(cases, 'nowhere', 'x')).toThrow(/no area "nowhere"/);
  });
});
