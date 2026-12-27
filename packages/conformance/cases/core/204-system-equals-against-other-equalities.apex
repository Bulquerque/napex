// System.equals beside == through an Object and the equals method: text by case, short Ids, collections of text, null fields.
Object lower = 'strasse é i';
Object upper = 'STRASSE É I';
System.debug('case ' + System.equals(lower, upper) + ' ' + (lower == upper) + ' ' + lower.equals(upper));
Object shortText = '001000000000001';
Object longText = '001000000000001AAA';
Object otherCase = '001000000000001aaa';
System.debug('ids ' + System.equals(shortText, longText) + ' ' + (shortText == longText) + ' ' + shortText.equals(longText) + ' ' + System.equals(longText, shortText) + ' ' + System.equals(shortText, otherCase));
String typedShort = '001000000000001';
String typedLong = '001000000000001AAA';
System.debug('typed ids ' + System.equals(typedShort, typedLong) + ' ' + (typedShort == typedLong));
System.debug('id cases ' + System.equals('00100000000000a', '00100000000000A') + ' ' + System.equals('00100000000000aAAA', '00100000000000AAAA'));
System.debug('lists ' + System.equals(new List<String>{ 'a' }, new List<String>{ 'A' }) + ' ' + System.equals(new Set<String>{ 'a' }, new Set<String>{ 'A' }));
System.debug('decimals in lists ' + System.equals(new List<Decimal>{ 1.5 }, new List<Decimal>{ 1.50 }));
System.debug('records ' + System.equals(new Account(Name = 'x'), new Account(Name = 'X')) + ' ' + System.equals(new Account(Name = null), new Account()));
System.debug('numbers ' + System.equals(16777217, 16777216.0) + ' ' + System.equals(9007199254740993L, Double.valueOf('9007199254740992')) + ' ' + System.equals(Double.valueOf('9007199254740992'), 9007199254740993L));
System.debug('type text ' + System.equals(Account.class, 'Account') + ' ' + System.equals(Account.SObjectType, 'Account') + ' ' + System.equals('Account', Account.SObjectType));
System.debug('time ' + System.equals(Time.newInstance(0, 0, 0, 0), Date.newInstance(1970, 1, 1)));
