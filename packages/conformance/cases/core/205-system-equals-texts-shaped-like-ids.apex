// Texts of 15 and 18 characters that differ by case: System.equals beside == through an Object and == of two Strings.
List<List<String>> pairs = new List<List<String>>{
    new List<String>{ 'abcdefghijklmno', 'ABCDEFGHIJKLMNO' },
    new List<String>{ 'abcdefghijklmn', 'ABCDEFGHIJKLMN' },
    new List<String>{ 'abcdefghijklmnop', 'ABCDEFGHIJKLMNOP' },
    new List<String>{ 'abcdefg hijklmn', 'ABCDEFG HIJKLMN' },
    new List<String>{ 'abcdefg-hijklmn', 'ABCDEFG-HIJKLMN' },
    new List<String>{ 'abcdefg_hijklmn', 'ABCDEFG_HIJKLMN' },
    new List<String>{ 'abcdefghijklmnopqr', 'ABCDEFGHIJKLMNOPQR' },
    new List<String>{ '00100000000000a', '00100000000000A' },
    new List<String>{ '00100000000000aAAA', '00100000000000AAAQ' },
    new List<String>{ '00100000000000aAAA', '00100000000000AAAA' },
    new List<String>{ '00100000000000A', '00100000000000AAAQ' },
    new List<String>{ '00100000000000A', '00100000000000aAAQ' },
    new List<String>{ '00100000000000A', '00100000000000AAAA' },
    new List<String>{ '00100000000000a', '00100000000000AAAA' },
    new List<String>{ '00100000000000A', '00100000000000AAAq' },
    new List<String>{ '00100000000000A', '00100000000000AXYZ' },
    new List<String>{ 'abcdefghijklmno', 'abcdefghijklmnoAAA' },
    new List<String>{ 'ABCDEFGHIJKLMNO', 'abcdefghijklmnoAAA' }
};
for (List<String> pair : pairs) {
    String a = pair[0];
    String b = pair[1];
    Object x = a;
    Object y = b;
    System.debug(a + ' ' + b + ' equals ' + System.equals(a, b) + ' ' + System.equals(b, a) + ' object ' + (x == y) + ' ' + x.equals(y) + ' text ' + (a == b));
}
