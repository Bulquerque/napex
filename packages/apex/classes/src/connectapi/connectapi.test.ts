import { describe, expect, it } from 'vitest';
import { orgRuntime } from '@napex/project/org-kit';

const run = (body: string, olderClass?: string, version?: number) => {
  const runtime = orgRuntime();
  if (olderClass) runtime.loadClass(`public class Older { ${olderClass} }`, 'Older.cls', undefined, version);
  runtime.loadClass(`@IsTest private class T { @IsTest static void t() { ${body} } }`, 'T.cls');
  return runtime.runTests('T').methods.map((m) => m.notImplemented ?? m.message ?? m.outcome);
};

const stops = (body: string, feature: string, olderClass?: string, version?: number) => expect(run(body, olderClass, version)).toEqual([expect.stringContaining(feature)]);

describe('what no recording of ConnectApi shows stops with a Gap', () => {
  it('names a type outside the table', () => {
    stops(`ConnectApi.ChatterFeeds.getFeed(null);`, 'type ConnectApi.ChatterFeeds');
    stops(`Object o = ConnectApi.FeedType.News;`, 'type ConnectApi.FeedType');
    stops(`ConnectApi.FeedItem i;`, 'type ConnectApi.FeedItem');
    stops(`Type t = Type.forName('ConnectApi.FeedItem');`, 'type ConnectApi.FeedItem');
    stops(`Type t = Type.forName('ConnectApi', 'CredentialInput');`, 'Type.forName of the namespace ConnectApi');
  });

  it('writes no JSON but that of an empty output', () => {
    stops(`JSON.serialize(new ConnectApi.CredentialInput());`, 'JSON of a ConnectApi.CredentialInput');
    stops(`JSON.serialize(ConnectApi.CalloutStatus.Enabled);`, 'JSON of a ConnectApi.CalloutStatus');
    stops(`ConnectApi.CredentialValue v = new ConnectApi.CredentialValue(); v.value = 'a'; JSON.serialize(v);`, 'JSON of a ConnectApi.CredentialValue with values');
    expect(run(`System.assertEquals('{}', JSON.serialize(new ConnectApi.CredentialValue()));`)).toEqual(['Pass']);
  });

  it('gives no key of an enum in JSON', () => {
    stops(`JSON.serialize(new Map<ConnectApi.CalloutStatus, Integer>{ ConnectApi.CalloutStatus.Enabled => 1 });`, 'JSON of a ConnectApi.CalloutStatus');
  });

  it('compares a value with no other kind', () => {
    stops(`new ConnectApi.CredentialValueInput().equals('x');`, 'comparing a ConnectApi.CredentialValueInput with a value of another kind');
    stops(`Object a = new ConnectApi.CredentialValueInput(); Object b = 5; Boolean c = a == b;`, '== between a number and a ConnectApi.CredentialValueInput');
  });

  it('prints map keys only in an order that is recorded', () => {
    const printing = (entries: string) => `ConnectApi.CredentialInput i = new ConnectApi.CredentialInput(); i.credentials = new Map<String, ConnectApi.CredentialValueInput>{ ${entries} }; String s = '' + i;`;
    stops(printing(`'B' => null, 'a' => null`), 'whose keys are null or differ in case');
    stops(printing(`null => null`), 'whose keys are null or differ in case');
    expect(run(printing(`'b' => null, 'a' => null`))).toEqual(['Pass']);
  });

  it('knows the build version only in a class of the version that made the output', () => {
    const made = `public static ConnectApi.NamedCredential made() { return new ConnectApi.NamedCredential(); }`;
    stops(`Older.made().getBuildVersion();`, 'made at API version 58 and read at 68', made, 58);
    stops(`String s = '' + Older.made();`, 'made at API version 58 and read at 68', made, 58);
  });

  it('prints at an older version only what is recorded there', () => {
    const printed = (type: string) => `public static String printed() { return '' + new ConnectApi.${type}(); }`;
    stops(`Older.printed();`, 'printing a ConnectApi.NamedCredentialInput at API version 58', printed('NamedCredentialInput'), 58);
    stops(`Older.printed();`, 'printing a ConnectApi.NetworkConnection at API version 58', printed('NetworkConnection'), 58);
    expect(run(`Older.printed();`, printed('NamedCredential'), 58)).toEqual(['Pass']);
  });
});

describe('an exception of ConnectApi', () => {
  it('has no constructor a class may call', () => {
    for (const name of ['ConnectApiException', 'NotFoundException', 'RateLimitException']) {
      const { compileProblem } = orgRuntime().runAnonymous(`throw new ConnectApi.${name}();`);
      expect(compileProblem).toBe(`Method is not visible: void ConnectApi.${name}.<init>()`);
    }
  });

  it('stops with a Gap when Type.newInstance reaches it', () => {
    for (const name of ['ConnectApiException', 'NotFoundException', 'RateLimitException']) stops(`ConnectApi.${name}.class.newInstance();`, `constructing a ConnectApi.${name}`);
  });
});
