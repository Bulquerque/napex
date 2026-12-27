import { describe, expect, it, vi } from 'vitest';
import type { CachePartition } from '@napex/apex-model';
import { orgRuntime } from '@napex/project/org-kit';

const partitions: CachePartition[] = [
  { namespace: 'local', name: 'Work', isDefault: true, orgCapacity: 1, sessionCapacity: 1 },
  { namespace: 'local', name: 'OrgOnly', isDefault: false, orgCapacity: 1, sessionCapacity: 0 },
];

const run = (source: string) => {
  const runtime = orgRuntime({ org: { cachePartitions: () => partitions } });
  runtime.loadClass(source, 'T.cls');
  return runtime.runTests('T').methods.map((m) => [m.name, m.outcome, m.message ?? m.notImplemented ?? null]);
};

describe('a partition with capacity', () => {
  it('stores, answers, removes and lists keys, through the partition and the statics', () => {
    expect(
      run(`@IsTest private class T { @IsTest static void a() {
        Cache.OrgPartition p = Cache.Org.getPartition('local.Work');
        p.put('k', 'v');
        System.assertEquals('v', p.get('k')); System.assert(p.contains('k')); System.assertEquals(new Set<String>{'k'}, p.getKeys());
        System.assertEquals('v', Cache.Org.get('local.Work.k')); System.assertEquals('v', Cache.Org.get('k'));
        System.assertEquals(new Map<String, Object>{'k' => 'v', 'x' => null}, p.get(new Set<String>{'k', 'x'}));
        System.assert(p.remove('k')); System.assert(!p.remove('k')); System.assert(!p.contains('k'));
              } }`),
    ).toEqual([['a', 'Pass', null]]);
  });

  it('drops a value once its time to live has passed (case cache/014)', () => {
    let now = 0;
    const clock = vi.spyOn(Date, 'now').mockImplementation(() => (now += 400_000));
    try {
      expect(
        run(`@IsTest private class T { @IsTest static void a() {
          Cache.OrgPartition p = Cache.Org.getPartition('local.Work');
          p.put('k', 'v', 300);
          System.assert(!p.contains('k')); System.assertEquals(null, p.get('k')); System.assertEquals(0, p.getKeys().size());
        } }`),
      ).toEqual([['a', 'Pass', null]]);
    } finally {
      clock.mockRestore();
    }
  });

  const RANDOM = `static String random() {
    List<String> parts = new List<String>();
    for (Integer i = 0; i < 1163; i++) parts.add(EncodingUtil.base64Encode(Crypto.generateDigest('SHA-512', Blob.valueOf('' + Math.random()))).substring(0, 86));
    return String.join(parts, '');
  }`;

  it('holds what fits, evicts the values used longest ago, and stops only at a read of one that may be evicted (tests/Tst_CacheEviction)', () => {
    expect(
      run(`@IsTest private class T {
        ${RANDOM}
        static void fill(Integer last) { for (Integer i = 1; i <= last; i++) Cache.Org.put('local.Work.k' + i, random()); }
        @IsTest static void below() {
          fill(12);
          Cache.Org.put('local.Work.repeats', 'x'.repeat(2000000));
          System.assertEquals(13, Cache.Org.getPartition('local.Work').getKeys().size());
        }
        @IsTest static void over() { fill(14); System.assert(!Cache.Org.contains('local.Work.k1')); System.assert(Cache.Org.contains('local.Work.k14')); }
        @IsTest static void undecided() { fill(14); Cache.Org.contains('local.Work.k4'); }
        @IsTest static void undecidedKeys() { fill(14); Cache.Org.getPartition('local.Work').getKeys(); }
        @IsTest static void undecidedPutAgain() { fill(14); Cache.Org.put('local.Work.k4', 'v'); System.assertEquals('v', Cache.Org.get('local.Work.k4')); }
      }`),
    ).toEqual([
      ['below', 'Pass', null],
      ['over', 'Pass', null],
      ['undecided', 'Fail', expect.stringContaining('may have evicted')],
      ['undecidedKeys', 'Fail', expect.stringContaining('may have evicted')],
      ['undecidedPutAgain', 'Pass', null],
    ]);
  });

  it('stops with a Gap when a put needs the room of a value that has expired', () => {
    let now = 0;
    const clock = vi.spyOn(Date, 'now').mockImplementation(() => (now += 1000));
    try {
      expect(
        run(`@IsTest private class T {
          ${RANDOM}
          @IsTest static void a() {
            Cache.Session.put('local.Work.expires', random(), 300);
            for (Integer i = 0; i < 400; i++) Datetime.now();
            for (Integer i = 1; i <= 6; i++) Cache.Session.put('local.Work.k' + i, random());
          }
        }`),
      ).toEqual([['a', 'Fail', expect.stringContaining('that holds an expired value')]]);
    } finally {
      clock.mockRestore();
    }
  });

  it('stops with a Gap at a value the org may refuse for its size (cache/016)', () => {
    expect(
      run(`@IsTest private class T {
        ${RANDOM}
        @IsTest static void large() { Cache.Org.put('local.Work.k', random() + random()); }
      }`),
    ).toEqual([['large', 'Fail', expect.stringContaining('which the org may refuse')]]);
  });

  it('counts a value as it is at each put, whatever the class and the value held before', () => {
    expect(
      run(`@IsTest private class T {
        ${RANDOM}
        static Map<String, String> filled = new Map<String, String>();
        public class Held { public String s = 'v'; }
        static Set<String> keysAfterPuts() {
          for (Integer i = 1; i <= 20; i++) Cache.Session.put('local.Work.k' + i, new Held());
          return Cache.Session.getPartition('local.Work').getKeys();
        }
        @IsTest static void first() { System.assertEquals(20, keysAfterPuts().size()); }
        @IsTest static void afterStaticsFilled() {
          for (Integer i = 0; i < 20; i++) filled.put('s' + i, random());
          System.assertEquals(20, keysAfterPuts().size());
        }
        @IsTest static void grown() {
          List<String> grown = new List<String>();
          Cache.Session.put('local.Work.grown', grown);
          grown.add(random()); grown.add(random());
          Cache.Session.put('local.Work.grown', grown);
        }
      }`),
    ).toEqual([
      ['afterStaticsFilled', 'Pass', null],
      ['first', 'Pass', null],
      ['grown', 'Fail', expect.stringContaining('which the org may refuse')],
    ]);
  });

  it('counts what an object of a class holds, and not the code of the class', () => {
    const code = Array.from({ length: 6000 }, (_, i) => `static Integer m${i}() { return ${i} * ${i + 7}; }`).join('\n');
    expect(
      run(`@IsTest private class T {
        public class Held { public String s; }
        ${code}
        @IsTest static void small() {
          for (Integer i = 0; i < 20; i++) { Held h = new Held(); h.s = 'v' + i; Cache.Org.put('local.Work.k' + i, h); }
          System.assert(Cache.Org.contains('local.Work.k19'));
        }
      }`),
    ).toEqual([['small', 'Pass', null]]);
  });

  it('keeps the org and session caches apart, and the reference that was put (cache/010)', () => {
    expect(
      run(`@IsTest private class T { @IsTest static void a() {
        List<String> xs = new List<String>{'a'};
        Cache.Org.put('local.Work.xs', xs); xs.add('b');
        System.assertEquals(2, ((List<String>) Cache.Org.get('local.Work.xs')).size());
        System.assert(!Cache.Session.contains('local.Work.xs'));
      } }`),
    ).toEqual([['a', 'Pass', null]]);
  });

  it('behaves as no capacity for the cache type the partition gives none', () => {
    expect(
      run(`@IsTest private class T { @IsTest static void a() {
        Cache.SessionPartition s = Cache.Session.getPartition('local.OrgOnly');
        s.put('k', 'v'); System.assert(s.isAvailable()); System.assertEquals(null, s.get('k')); System.assert(s.getCapacity() == 0);
      } }`),
    ).toEqual([['a', 'Pass', null]]);
  });

  it('gives every test method what @TestSetup put, and nothing another method put (tests/Tst_Cache)', () => {
    expect(
      run(`@IsTest private class T {
        @TestSetup static void setup() { Cache.Org.put('local.Work.k', 'v'); }
        @IsTest static void a() { System.assertEquals('v', Cache.Org.get('local.Work.k')); Cache.Org.put('local.Work.k', 'w'); Cache.Org.put('local.Work.x', 'x'); }
        @IsTest static void b() { System.assertEquals('v', Cache.Org.get('local.Work.k')); System.assert(!Cache.Org.contains('local.Work.x')); }
      }`),
    ).toEqual([
      ['a', 'Pass', null],
      ['b', 'Pass', null],
    ]);
  });

  it('refuses a name no source file defines, as the org does', () => {
    expect(
      run(`@IsTest private class T { @IsTest static void a() {
        try { Cache.Org.getPartition('local.Nope'); System.assert(false); } catch (Cache.Org.OrgCacheException e) { System.assertEquals('Invalid partition - partition \\'local.Nope\\' does not exist.', e.getMessage()); }
      } }`),
    ).toEqual([['a', 'Pass', null]]);
  });
});
