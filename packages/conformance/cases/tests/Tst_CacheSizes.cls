// variant: platform-cache
// What values count for in a Session cache partition of 1 MB, as getCapacity says it: each method fails with its readings, as shape=copies=percent.
@IsTest
private class Tst_CacheSizes {
  class Row { String a; Integer b; Datetime c; Row next; Object other; Decimal d; Boolean e; Map<String, Object> m; }
  class Small { String s; Integer n; }
  class Wide { String firstLongFieldName; String secondLongFieldName; String thirdLongFieldName; String fourthLongFieldName; String fifthLongFieldName; Integer sixthLongFieldName; Integer seventhLongFieldName; Boolean eighthLongFieldName; Datetime ninthLongFieldName; Small tenthLongFieldName; }
  enum Hue { RED, BLUE }
  static final Cache.SessionPartition SESSION = Cache.Session.getPartition('local.SbCache');
  static List<String> readings = new List<String>();
  static String digits;

  static String text(Integer start, Integer length) {
    if (digits == null) {
      List<String> parts = new List<String>();
      for (Integer i = 0; i < 1600; i++) parts.add(EncodingUtil.base64Encode(Crypto.generateDigest('SHA-512', Blob.valueOf('v' + i))).substring(0, 86));
      digits = String.join(parts, '');
    }
    return digits.substring(start, start + length);
  }

  static void read(String shape, Integer copies, Object value) {
    for (String k : SESSION.getKeys()) SESSION.remove(k);
    for (Integer i = 0; i < copies; i++) SESSION.put(shape + 'n' + i, value);
    readings.add(shape + '=' + copies + '=' + SESSION.getCapacity());
  }

  static void show() { System.assert(false, String.join(readings, ' ')); }

  static Small small(Integer i) { Small s = new Small(); s.s = 'v' + i; s.n = i; return s; }

  static Row row(Integer i) {
    Row r = new Row(); r.a = text(i * 40, 40); r.b = i; r.c = Datetime.newInstanceGmt(2026, 1, 1).addMinutes(i * 77); r.d = i * 1.25; r.e = true;
    r.m = new Map<String, Object>{ 'name' => 'row ' + i, 'n' => i };
    return r;
  }

  @IsTest
  static void strings() {
    read('one', 100, 'x');
    read('random40', 100, text(0, 40));
    read('random5000', 100, text(0, 5000));
    read('random100000', 6, text(0, 100000));
    read('random135000', 4, text(0, 135000));
    read('repeated2000', 100, 'x'.repeat(2000));
    read('repeated300000', 20, 'x'.repeat(300000));
    read('notLatin', 100, '€æø'.repeat(3000));
    List<Object> rows = new List<Object>();
    for (Integer i = 0; i < 1500; i++) rows.add(new Map<String, Object>{ 'id' => i, 'name' => 'row ' + i, 'flag' => true });
    read('json20000', 100, JSON.serialize(rows).left(20000));
    read('json60000', 20, JSON.serialize(rows).left(60000));
    show();
  }

  @IsTest
  static void singles() {
    read('integer', 100, 1);
    read('long', 100, 1234567890123L);
    read('decimal', 100, 1.25);
    read('boolean', 100, true);
    read('date', 100, Date.newInstance(2026, 1, 1));
    read('datetime', 100, Datetime.newInstanceGmt(2026, 1, 1));
    read('blob', 100, Blob.valueOf(text(0, 40)));
    read('enum', 100, Hue.RED);
    read('emptyList', 100, new List<String>());
    read('emptyMap', 100, new Map<String, Object>());
    read('small', 100, small(1));
    read('wideOfNulls', 100, new Wide());
    read('row', 100, row(1));
    read('account', 100, new Account(Name = 'Acme'));
    show();
  }

  @IsTest
  static void lists() {
    List<Small> same = new List<Small>(); for (Integer i = 0; i < 5000; i++) same.add(small(1)); read('sameSmall5000', 10, same);
    List<Small> differ = new List<Small>(); for (Integer i = 0; i < 2000; i++) differ.add(small(i)); read('small2000', 10, differ);
    List<Wide> wides = new List<Wide>(); for (Integer i = 0; i < 1000; i++) wides.add(new Wide()); read('wideOfNulls1000', 10, wides);
    List<Row> rows = new List<Row>(); for (Integer i = 0; i < 300; i++) rows.add(row(i)); read('row300', 10, rows);
    List<Account> accounts = new List<Account>(); for (Integer i = 0; i < 1000; i++) accounts.add(new Account(Name = 'A' + i, NumberOfEmployees = i)); read('account1000', 10, accounts);
    show();
  }

  @IsTest
  static void collections() {
    List<String> blanks = new List<String>(); for (Integer i = 0; i < 5000; i++) blanks.add(null); read('nulls5000', 10, blanks);
    List<Boolean> flags = new List<Boolean>(); for (Integer i = 0; i < 5000; i++) flags.add(Math.mod(i * i, 7) < 3); read('booleans5000', 10, flags);
    List<Decimal> decimals = new List<Decimal>(); for (Integer i = 0; i < 1000; i++) decimals.add(i * 1.25); read('decimals1000', 10, decimals);
    List<Integer> integers = new List<Integer>(); for (Integer i = 0; i < 5000; i++) integers.add(Math.mod(i * 7919, 1000003)); read('integers5000', 10, integers);
    Map<String, Object> pairs = new Map<String, Object>(); for (Integer i = 0; i < 1000; i++) pairs.put(text(i * 40, 40), i); read('map1000', 5, pairs);
    Set<String> names = new Set<String>(); for (Integer i = 0; i < 1000; i++) names.add('name' + i); read('set1000', 10, names);
    List<List<Integer>> nested = new List<List<Integer>>(); for (Integer i = 0; i < 1000; i++) nested.add(new List<Integer>{ i }); read('lists1000', 10, nested);
    List<Map<String, Object>> maps = new List<Map<String, Object>>(); for (Integer i = 0; i < 1000; i++) maps.add(new Map<String, Object>{ 'id' => i, 'flag' => true }); read('maps1000', 10, maps);
    show();
  }
}
