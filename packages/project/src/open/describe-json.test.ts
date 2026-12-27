import { mkdirSync, mkdtempSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { describe, expect, it } from 'vitest';
import { openSession } from '../testing/session.ts';

const dir = mkdtempSync(join(tmpdir(), 'napex-describe-json-'));
const put = (path: string, body: string) => {
  mkdirSync(join(dir, path, '..'), { recursive: true });
  writeFileSync(join(dir, path), body);
};

put('sfdx-project.json', JSON.stringify({ packageDirectories: [{ path: 'force-app', default: true }], sourceApiVersion: '68.0' }));
put('force-app/objects/Account/Account.object-meta.xml', '<CustomObject xmlns="http://soap.sforce.com/2006/04/metadata"><enableFeeds>false</enableFeeds></CustomObject>');

const calls = {
  sourceTurnsFeedsOff: `System.assert(JSON.serialize(Account.SObjectType.getDescribe()).contains('"feedEnabled":false'));`,
  isFeedEnabledToo: `System.assert(!Account.SObjectType.getDescribe().isFeedEnabled());`,
  emptyChildren: `System.assert(JSON.serialize(CaseTeamRole.SObjectType.getDescribe()).contains('"childRelationships":[]'));`,
};
put('force-app/classes/DescribeJsonTest.cls', `@IsTest private class DescribeJsonTest {\n${Object.entries(calls).map(([name, body]) => `  @IsTest static void ${name}() { ${body} }`).join('\n')}\n}`);

describe('the JSON of a describe', () => {
  it('follows the source, and lists no child relationship where the org lists none', () => {
    const result = openSession({ folder: dir }).run('DescribeJsonTest');
    expect(Object.fromEntries(result.methods.map((m) => [m.name, m.notImplemented ? 'Gap' : m.outcome]))).toEqual({
      sourceTurnsFeedsOff: 'Pass',
      isFeedEnabledToo: 'Pass',
      emptyChildren: 'Pass',
    });
  });
});
