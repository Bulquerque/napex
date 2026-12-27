// variant: platform-cache
// What a put evicts from a full Platform Cache partition of 1 MB: the values used longest ago, until at most 80 percent is held.
@IsTest
private class Tst_CacheEviction {
  static final Cache.OrgPartition ORG = Cache.Org.getPartition('local.SbCache');
  static final Cache.SessionPartition SESSION = Cache.Session.getPartition('local.SbCache');
  static String digits;

  static String value(Integer n) {
    if (digits == null) {
      List<String> parts = new List<String>();
      for (Integer i = 0; i < 1600; i++) parts.add(EncodingUtil.base64Encode(Crypto.generateDigest('SHA-512', Blob.valueOf('v' + i))).substring(0, 86));
      digits = String.join(parts, '');
    }
    return digits.substring(n * 1000, n * 1000 + 100000);
  }

  static void fillSession(Integer first, Integer last) {
    for (Integer n = first; n <= last; n++) SESSION.put('k' + n, value(n));
  }

  @TestSetup
  static void setup() {
    SESSION.put('fromsetup', value(0));
  }

  @IsTest
  static void sessionEvictsTheOldest() {
    SESSION.remove('fromsetup');
    fillSession(1, 6);
    System.assertEquals(new Set<String>{ 'k1', 'k2', 'k3', 'k4', 'k5', 'k6' }, SESSION.getKeys(), 'six fit');
    fillSession(7, 7);
    System.assertEquals(new Set<String>{ 'k3', 'k4', 'k5', 'k6', 'k7' }, SESSION.getKeys(), 'the seventh evicts two');
    fillSession(8, 9);
    System.assertEquals(new Set<String>{ 'k5', 'k6', 'k7', 'k8', 'k9' }, SESSION.getKeys(), 'the ninth evicts two');
  }

  @IsTest
  static void orgEvictsTheOldest() {
    for (Integer n = 1; n <= 13; n++) ORG.put('k' + n, value(n));
    System.assertEquals(13, ORG.getKeys().size(), 'thirteen fit');
    ORG.put('k14', value(14));
    for (Integer n = 1; n <= 3; n++) System.assertEquals(false, ORG.contains('k' + n), 'evicted k' + n);
    for (Integer n = 5; n <= 14; n++) System.assertEquals(value(n), ORG.get('k' + n), 'kept k' + n);
  }

  @IsTest
  static void aReadKeepsAValue() {
    SESSION.remove('fromsetup');
    fillSession(1, 6);
    SESSION.get('k1');
    fillSession(7, 7);
    System.assertEquals(new Set<String>{ 'k1', 'k4', 'k5', 'k6', 'k7' }, SESSION.getKeys(), 'get');
    SESSION.contains('k4');
    fillSession(8, 9);
    System.assertEquals(new Set<String>{ 'k1', 'k4', 'k7', 'k8', 'k9' }, SESSION.getKeys(), 'contains');
    SESSION.get(new Set<String>{ 'k1' });
    SESSION.contains(new Set<String>{ 'k4' });
    fillSession(10, 11);
    System.assertEquals(new Set<String>{ 'k1', 'k4', 'k9', 'k10', 'k11' }, SESSION.getKeys(), 'sets of keys');
    SESSION.getKeys();
    fillSession(12, 13);
    System.assertEquals(new Set<String>{ 'k4', 'k10', 'k11', 'k12', 'k13' }, SESSION.getKeys(), 'getKeys');
  }

  @IsTest
  static void anOverwriteCountsBothValues() {
    SESSION.remove('fromsetup');
    fillSession(1, 6);
    fillSession(4, 4);
    System.assertEquals(new Set<String>{ 'k3', 'k4', 'k5', 'k6' }, SESSION.getKeys(), 'in a full partition');
    fillSession(3, 3);
    fillSession(7, 8);
    System.assertEquals(new Set<String>{ 'k3', 'k4', 'k5', 'k6', 'k7', 'k8' }, SESSION.getKeys(), 'with room for both');
    fillSession(9, 9);
    System.assertEquals(new Set<String>{ 'k3', 'k4', 'k7', 'k8', 'k9' }, SESSION.getKeys(), 'the overwritten one is new again');
  }

  @IsTest
  static void anEvictedKeyIsNotThere() {
    SESSION.remove('fromsetup');
    fillSession(1, 7);
    System.assertEquals(null, SESSION.get('k1'), 'get');
    System.assertEquals(false, SESSION.contains('k1'), 'contains');
    System.assertEquals(false, SESSION.remove('k1'), 'remove');
    System.assertEquals(new Map<String, Object>{ 'k1' => null }, SESSION.get(new Set<String>{ 'k1' }), 'get of a set');
    fillSession(1, 1);
    System.assertEquals(value(1), SESSION.get('k1'), 'put again');
  }

  @IsTest
  static void aValueFromSetupIsTheOldest() {
    fillSession(1, 6);
    System.assertEquals(new Set<String>{ 'k2', 'k3', 'k4', 'k5', 'k6' }, SESSION.getKeys(), 'keys');
  }

  @IsTest
  static void aValueIsSizedWhenItIsPut() {
    SESSION.remove('fromsetup');
    List<String> grown = new List<String>{ 'a' };
    SESSION.put('grown', grown);
    for (Integer n = 0; n < 1000; n++) grown.add(value(n / 100).substring(n * 40, n * 40 + 40));
    fillSession(1, 6);
    System.assertEquals(1001, ((List<String>) SESSION.get('grown')).size(), 'still held');
    System.assertEquals(7, SESSION.getKeys().size(), 'nothing evicted');
  }
}
