// How a text that is no Id gets into an Id field of a record, and what reading and asserting it make of it.
String k(Object o) {
    if (o == null) return 'null';
    try {
        Date d = (Date) o;
        return 'Date';
    } catch (System.TypeException e) {
        return e.getMessage().substringBetween('runtime type ', ' to ') + ':' + o;
    }
}
Contact r = new Contact();
try { r.put('AccountId', 'some text'); System.debug('put done'); } catch (Exception e) { System.debug('put ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.debug('put field ' + k(r.AccountId)); } catch (Exception e) { System.debug('put field ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('put get ' + k(r.get(f))); } catch (Exception e) { System.debug('put get ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String s = r.AccountId; System.debug('put string ' + k(s)); } catch (Exception e) { System.debug('put string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('put == text ' + (r.AccountId == 'some text')); } catch (Exception e) { System.debug('put equals text ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('put == other ' + (r.AccountId == 'other')); } catch (Exception e) { System.debug('put equals other ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('put == self ' + (r.AccountId == r.AccountId)); } catch (Exception e) { System.debug('put equals self ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r.put('AccountId', 'some text'); System.debug('put done'); } catch (Exception e) { System.debug('put ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals(r.AccountId, r.AccountId); System.debug('put same eq passes'); } catch (Exception e) { System.debug('put same eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r.put('AccountId', 'some text'); System.debug('put done'); } catch (Exception e) { System.debug('put ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals(r.AccountId, r.AccountId); System.debug('put same ne passes'); } catch (Exception e) { System.debug('put same ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r.put('AccountId', 'some text'); System.debug('put done'); } catch (Exception e) { System.debug('put ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals('some text', r.AccountId); System.debug('put text first eq passes'); } catch (Exception e) { System.debug('put text first eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r.put('AccountId', 'some text'); System.debug('put done'); } catch (Exception e) { System.debug('put ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals('some text', r.AccountId); System.debug('put text first ne passes'); } catch (Exception e) { System.debug('put text first ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r.put('AccountId', 'some text'); System.debug('put done'); } catch (Exception e) { System.debug('put ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals(r.AccountId, 'some text'); System.debug('put text last eq passes'); } catch (Exception e) { System.debug('put text last eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r.put('AccountId', 'some text'); System.debug('put done'); } catch (Exception e) { System.debug('put ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals(r.AccountId, 'some text'); System.debug('put text last ne passes'); } catch (Exception e) { System.debug('put text last ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r.put('AccountId', 'some text'); System.debug('put done'); } catch (Exception e) { System.debug('put ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals(r.AccountId, 'other'); System.debug('put other eq passes'); } catch (Exception e) { System.debug('put other eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r.put('AccountId', 'some text'); System.debug('put done'); } catch (Exception e) { System.debug('put ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals(r.AccountId, 'other'); System.debug('put other ne passes'); } catch (Exception e) { System.debug('put other ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r.put('AccountId', 'some text'); System.debug('put done'); } catch (Exception e) { System.debug('put ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals('other', r.AccountId); System.debug('put other first eq passes'); } catch (Exception e) { System.debug('put other first eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r.put('AccountId', 'some text'); System.debug('put done'); } catch (Exception e) { System.debug('put ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals('other', r.AccountId); System.debug('put other first ne passes'); } catch (Exception e) { System.debug('put other first ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r.put('AccountId', 'some text'); System.debug('put done'); } catch (Exception e) { System.debug('put ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals(r.get(f), 'some text'); System.debug('put get eq passes'); } catch (Exception e) { System.debug('put get eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r.put('AccountId', 'some text'); System.debug('put done'); } catch (Exception e) { System.debug('put ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals(r.get(f), 'some text'); System.debug('put get ne passes'); } catch (Exception e) { System.debug('put get ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
String k(Object o) {
    if (o == null) return 'null';
    try {
        Date d = (Date) o;
        return 'Date';
    } catch (System.TypeException e) {
        return e.getMessage().substringBetween('runtime type ', ' to ') + ':' + o;
    }
}
String given = 'some text';
Contact r = new Contact();
try { r = new Contact(AccountId = given); System.debug('constructor done'); } catch (Exception e) { System.debug('constructor ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.debug('constructor field ' + k(r.AccountId)); } catch (Exception e) { System.debug('constructor field ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('constructor get ' + k(r.get(f))); } catch (Exception e) { System.debug('constructor get ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String s = r.AccountId; System.debug('constructor string ' + k(s)); } catch (Exception e) { System.debug('constructor string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('constructor == text ' + (r.AccountId == 'some text')); } catch (Exception e) { System.debug('constructor equals text ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('constructor == other ' + (r.AccountId == 'other')); } catch (Exception e) { System.debug('constructor equals other ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('constructor == self ' + (r.AccountId == r.AccountId)); } catch (Exception e) { System.debug('constructor equals self ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
String given = 'some text';
Contact r = new Contact();
try { r = new Contact(AccountId = given); System.debug('constructor done'); } catch (Exception e) { System.debug('constructor ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals(r.AccountId, r.AccountId); System.debug('constructor same eq passes'); } catch (Exception e) { System.debug('constructor same eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
String given = 'some text';
Contact r = new Contact();
try { r = new Contact(AccountId = given); System.debug('constructor done'); } catch (Exception e) { System.debug('constructor ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals(r.AccountId, r.AccountId); System.debug('constructor same ne passes'); } catch (Exception e) { System.debug('constructor same ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
String given = 'some text';
Contact r = new Contact();
try { r = new Contact(AccountId = given); System.debug('constructor done'); } catch (Exception e) { System.debug('constructor ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals('some text', r.AccountId); System.debug('constructor text first eq passes'); } catch (Exception e) { System.debug('constructor text first eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
String given = 'some text';
Contact r = new Contact();
try { r = new Contact(AccountId = given); System.debug('constructor done'); } catch (Exception e) { System.debug('constructor ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals('some text', r.AccountId); System.debug('constructor text first ne passes'); } catch (Exception e) { System.debug('constructor text first ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
String given = 'some text';
Contact r = new Contact();
try { r = new Contact(AccountId = given); System.debug('constructor done'); } catch (Exception e) { System.debug('constructor ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals(r.AccountId, 'some text'); System.debug('constructor text last eq passes'); } catch (Exception e) { System.debug('constructor text last eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
String given = 'some text';
Contact r = new Contact();
try { r = new Contact(AccountId = given); System.debug('constructor done'); } catch (Exception e) { System.debug('constructor ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals(r.AccountId, 'some text'); System.debug('constructor text last ne passes'); } catch (Exception e) { System.debug('constructor text last ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
String given = 'some text';
Contact r = new Contact();
try { r = new Contact(AccountId = given); System.debug('constructor done'); } catch (Exception e) { System.debug('constructor ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals(r.AccountId, 'other'); System.debug('constructor other eq passes'); } catch (Exception e) { System.debug('constructor other eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
String given = 'some text';
Contact r = new Contact();
try { r = new Contact(AccountId = given); System.debug('constructor done'); } catch (Exception e) { System.debug('constructor ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals(r.AccountId, 'other'); System.debug('constructor other ne passes'); } catch (Exception e) { System.debug('constructor other ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
String given = 'some text';
Contact r = new Contact();
try { r = new Contact(AccountId = given); System.debug('constructor done'); } catch (Exception e) { System.debug('constructor ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals('other', r.AccountId); System.debug('constructor other first eq passes'); } catch (Exception e) { System.debug('constructor other first eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
String given = 'some text';
Contact r = new Contact();
try { r = new Contact(AccountId = given); System.debug('constructor done'); } catch (Exception e) { System.debug('constructor ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals('other', r.AccountId); System.debug('constructor other first ne passes'); } catch (Exception e) { System.debug('constructor other first ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
String given = 'some text';
Contact r = new Contact();
try { r = new Contact(AccountId = given); System.debug('constructor done'); } catch (Exception e) { System.debug('constructor ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals(r.get(f), 'some text'); System.debug('constructor get eq passes'); } catch (Exception e) { System.debug('constructor get eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
String given = 'some text';
Contact r = new Contact();
try { r = new Contact(AccountId = given); System.debug('constructor done'); } catch (Exception e) { System.debug('constructor ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals(r.get(f), 'some text'); System.debug('constructor get ne passes'); } catch (Exception e) { System.debug('constructor get ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
String k(Object o) {
    if (o == null) return 'null';
    try {
        Date d = (Date) o;
        return 'Date';
    } catch (System.TypeException e) {
        return e.getMessage().substringBetween('runtime type ', ' to ') + ':' + o;
    }
}
Account r = new Account();
try { r = (Account) JSON.deserialize('{"Id":"id-1"}', Account.class); System.debug('json id done'); } catch (Exception e) { System.debug('json id ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Id';
try { System.debug('json id field ' + k(r.Id)); } catch (Exception e) { System.debug('json id field ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('json id get ' + k(r.get(f))); } catch (Exception e) { System.debug('json id get ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String s = r.Id; System.debug('json id string ' + k(s)); } catch (Exception e) { System.debug('json id string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('json id == text ' + (r.Id == 'id-1')); } catch (Exception e) { System.debug('json id equals text ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('json id == other ' + (r.Id == 'other')); } catch (Exception e) { System.debug('json id equals other ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('json id == self ' + (r.Id == r.Id)); } catch (Exception e) { System.debug('json id equals self ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Account r = new Account();
try { r = (Account) JSON.deserialize('{"Id":"id-1"}', Account.class); System.debug('json id done'); } catch (Exception e) { System.debug('json id ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Id';
try { System.assertEquals(r.Id, r.Id); System.debug('json id same eq passes'); } catch (Exception e) { System.debug('json id same eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Account r = new Account();
try { r = (Account) JSON.deserialize('{"Id":"id-1"}', Account.class); System.debug('json id done'); } catch (Exception e) { System.debug('json id ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Id';
try { System.assertNotEquals(r.Id, r.Id); System.debug('json id same ne passes'); } catch (Exception e) { System.debug('json id same ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Account r = new Account();
try { r = (Account) JSON.deserialize('{"Id":"id-1"}', Account.class); System.debug('json id done'); } catch (Exception e) { System.debug('json id ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Id';
try { System.assertEquals('id-1', r.Id); System.debug('json id text first eq passes'); } catch (Exception e) { System.debug('json id text first eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Account r = new Account();
try { r = (Account) JSON.deserialize('{"Id":"id-1"}', Account.class); System.debug('json id done'); } catch (Exception e) { System.debug('json id ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Id';
try { System.assertNotEquals('id-1', r.Id); System.debug('json id text first ne passes'); } catch (Exception e) { System.debug('json id text first ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Account r = new Account();
try { r = (Account) JSON.deserialize('{"Id":"id-1"}', Account.class); System.debug('json id done'); } catch (Exception e) { System.debug('json id ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Id';
try { System.assertEquals(r.Id, 'id-1'); System.debug('json id text last eq passes'); } catch (Exception e) { System.debug('json id text last eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Account r = new Account();
try { r = (Account) JSON.deserialize('{"Id":"id-1"}', Account.class); System.debug('json id done'); } catch (Exception e) { System.debug('json id ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Id';
try { System.assertNotEquals(r.Id, 'id-1'); System.debug('json id text last ne passes'); } catch (Exception e) { System.debug('json id text last ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Account r = new Account();
try { r = (Account) JSON.deserialize('{"Id":"id-1"}', Account.class); System.debug('json id done'); } catch (Exception e) { System.debug('json id ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Id';
try { System.assertEquals(r.Id, 'other'); System.debug('json id other eq passes'); } catch (Exception e) { System.debug('json id other eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Account r = new Account();
try { r = (Account) JSON.deserialize('{"Id":"id-1"}', Account.class); System.debug('json id done'); } catch (Exception e) { System.debug('json id ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Id';
try { System.assertNotEquals(r.Id, 'other'); System.debug('json id other ne passes'); } catch (Exception e) { System.debug('json id other ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Account r = new Account();
try { r = (Account) JSON.deserialize('{"Id":"id-1"}', Account.class); System.debug('json id done'); } catch (Exception e) { System.debug('json id ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Id';
try { System.assertEquals('other', r.Id); System.debug('json id other first eq passes'); } catch (Exception e) { System.debug('json id other first eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Account r = new Account();
try { r = (Account) JSON.deserialize('{"Id":"id-1"}', Account.class); System.debug('json id done'); } catch (Exception e) { System.debug('json id ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Id';
try { System.assertNotEquals('other', r.Id); System.debug('json id other first ne passes'); } catch (Exception e) { System.debug('json id other first ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Account r = new Account();
try { r = (Account) JSON.deserialize('{"Id":"id-1"}', Account.class); System.debug('json id done'); } catch (Exception e) { System.debug('json id ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Id';
try { System.assertEquals(r.get(f), 'id-1'); System.debug('json id get eq passes'); } catch (Exception e) { System.debug('json id get eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Account r = new Account();
try { r = (Account) JSON.deserialize('{"Id":"id-1"}', Account.class); System.debug('json id done'); } catch (Exception e) { System.debug('json id ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Id';
try { System.assertNotEquals(r.get(f), 'id-1'); System.debug('json id get ne passes'); } catch (Exception e) { System.debug('json id get ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
String k(Object o) {
    if (o == null) return 'null';
    try {
        Date d = (Date) o;
        return 'Date';
    } catch (System.TypeException e) {
        return e.getMessage().substringBetween('runtime type ', ' to ') + ':' + o;
    }
}
Contact r = new Contact();
try { r = (Contact) JSON.deserialize('{"AccountId":"some text"}', Contact.class); System.debug('json lookup done'); } catch (Exception e) { System.debug('json lookup ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.debug('json lookup field ' + k(r.AccountId)); } catch (Exception e) { System.debug('json lookup field ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('json lookup get ' + k(r.get(f))); } catch (Exception e) { System.debug('json lookup get ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String s = r.AccountId; System.debug('json lookup string ' + k(s)); } catch (Exception e) { System.debug('json lookup string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('json lookup == text ' + (r.AccountId == 'some text')); } catch (Exception e) { System.debug('json lookup equals text ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('json lookup == other ' + (r.AccountId == 'other')); } catch (Exception e) { System.debug('json lookup equals other ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('json lookup == self ' + (r.AccountId == r.AccountId)); } catch (Exception e) { System.debug('json lookup equals self ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r = (Contact) JSON.deserialize('{"AccountId":"some text"}', Contact.class); System.debug('json lookup done'); } catch (Exception e) { System.debug('json lookup ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals(r.AccountId, r.AccountId); System.debug('json lookup same eq passes'); } catch (Exception e) { System.debug('json lookup same eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r = (Contact) JSON.deserialize('{"AccountId":"some text"}', Contact.class); System.debug('json lookup done'); } catch (Exception e) { System.debug('json lookup ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals(r.AccountId, r.AccountId); System.debug('json lookup same ne passes'); } catch (Exception e) { System.debug('json lookup same ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r = (Contact) JSON.deserialize('{"AccountId":"some text"}', Contact.class); System.debug('json lookup done'); } catch (Exception e) { System.debug('json lookup ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals('some text', r.AccountId); System.debug('json lookup text first eq passes'); } catch (Exception e) { System.debug('json lookup text first eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r = (Contact) JSON.deserialize('{"AccountId":"some text"}', Contact.class); System.debug('json lookup done'); } catch (Exception e) { System.debug('json lookup ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals('some text', r.AccountId); System.debug('json lookup text first ne passes'); } catch (Exception e) { System.debug('json lookup text first ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r = (Contact) JSON.deserialize('{"AccountId":"some text"}', Contact.class); System.debug('json lookup done'); } catch (Exception e) { System.debug('json lookup ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals(r.AccountId, 'some text'); System.debug('json lookup text last eq passes'); } catch (Exception e) { System.debug('json lookup text last eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r = (Contact) JSON.deserialize('{"AccountId":"some text"}', Contact.class); System.debug('json lookup done'); } catch (Exception e) { System.debug('json lookup ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals(r.AccountId, 'some text'); System.debug('json lookup text last ne passes'); } catch (Exception e) { System.debug('json lookup text last ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r = (Contact) JSON.deserialize('{"AccountId":"some text"}', Contact.class); System.debug('json lookup done'); } catch (Exception e) { System.debug('json lookup ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals(r.AccountId, 'other'); System.debug('json lookup other eq passes'); } catch (Exception e) { System.debug('json lookup other eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r = (Contact) JSON.deserialize('{"AccountId":"some text"}', Contact.class); System.debug('json lookup done'); } catch (Exception e) { System.debug('json lookup ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals(r.AccountId, 'other'); System.debug('json lookup other ne passes'); } catch (Exception e) { System.debug('json lookup other ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r = (Contact) JSON.deserialize('{"AccountId":"some text"}', Contact.class); System.debug('json lookup done'); } catch (Exception e) { System.debug('json lookup ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals('other', r.AccountId); System.debug('json lookup other first eq passes'); } catch (Exception e) { System.debug('json lookup other first eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r = (Contact) JSON.deserialize('{"AccountId":"some text"}', Contact.class); System.debug('json lookup done'); } catch (Exception e) { System.debug('json lookup ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals('other', r.AccountId); System.debug('json lookup other first ne passes'); } catch (Exception e) { System.debug('json lookup other first ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r = (Contact) JSON.deserialize('{"AccountId":"some text"}', Contact.class); System.debug('json lookup done'); } catch (Exception e) { System.debug('json lookup ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertEquals(r.get(f), 'some text'); System.debug('json lookup get eq passes'); } catch (Exception e) { System.debug('json lookup get eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact r = new Contact();
try { r = (Contact) JSON.deserialize('{"AccountId":"some text"}', Contact.class); System.debug('json lookup done'); } catch (Exception e) { System.debug('json lookup ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'AccountId';
try { System.assertNotEquals(r.get(f), 'some text'); System.debug('json lookup get ne passes'); } catch (Exception e) { System.debug('json lookup get ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
String k(Object o) {
    if (o == null) return 'null';
    try {
        Date d = (Date) o;
        return 'Date';
    } catch (System.TypeException e) {
        return e.getMessage().substringBetween('runtime type ', ' to ') + ':' + o;
    }
}
Sb_NpspItem__mdt r = new Sb_NpspItem__mdt();
try { r = (Sb_NpspItem__mdt) JSON.deserialize('{"Group__c":"Account1"}', Sb_NpspItem__mdt.class); System.debug('json metadata done'); } catch (Exception e) { System.debug('json metadata ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Group__c';
try { System.debug('json metadata field ' + k(r.Group__c)); } catch (Exception e) { System.debug('json metadata field ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('json metadata get ' + k(r.get(f))); } catch (Exception e) { System.debug('json metadata get ' + e.getTypeName() + ': ' + e.getMessage()); }
try { String s = r.Group__c; System.debug('json metadata string ' + k(s)); } catch (Exception e) { System.debug('json metadata string ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('json metadata == text ' + (r.Group__c == 'Account1')); } catch (Exception e) { System.debug('json metadata equals text ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('json metadata == other ' + (r.Group__c == 'other')); } catch (Exception e) { System.debug('json metadata equals other ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('json metadata == self ' + (r.Group__c == r.Group__c)); } catch (Exception e) { System.debug('json metadata equals self ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Sb_NpspItem__mdt r = new Sb_NpspItem__mdt();
try { r = (Sb_NpspItem__mdt) JSON.deserialize('{"Group__c":"Account1"}', Sb_NpspItem__mdt.class); System.debug('json metadata done'); } catch (Exception e) { System.debug('json metadata ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Group__c';
try { System.assertEquals(r.Group__c, r.Group__c); System.debug('json metadata same eq passes'); } catch (Exception e) { System.debug('json metadata same eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Sb_NpspItem__mdt r = new Sb_NpspItem__mdt();
try { r = (Sb_NpspItem__mdt) JSON.deserialize('{"Group__c":"Account1"}', Sb_NpspItem__mdt.class); System.debug('json metadata done'); } catch (Exception e) { System.debug('json metadata ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Group__c';
try { System.assertNotEquals(r.Group__c, r.Group__c); System.debug('json metadata same ne passes'); } catch (Exception e) { System.debug('json metadata same ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Sb_NpspItem__mdt r = new Sb_NpspItem__mdt();
try { r = (Sb_NpspItem__mdt) JSON.deserialize('{"Group__c":"Account1"}', Sb_NpspItem__mdt.class); System.debug('json metadata done'); } catch (Exception e) { System.debug('json metadata ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Group__c';
try { System.assertEquals('Account1', r.Group__c); System.debug('json metadata text first eq passes'); } catch (Exception e) { System.debug('json metadata text first eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Sb_NpspItem__mdt r = new Sb_NpspItem__mdt();
try { r = (Sb_NpspItem__mdt) JSON.deserialize('{"Group__c":"Account1"}', Sb_NpspItem__mdt.class); System.debug('json metadata done'); } catch (Exception e) { System.debug('json metadata ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Group__c';
try { System.assertNotEquals('Account1', r.Group__c); System.debug('json metadata text first ne passes'); } catch (Exception e) { System.debug('json metadata text first ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Sb_NpspItem__mdt r = new Sb_NpspItem__mdt();
try { r = (Sb_NpspItem__mdt) JSON.deserialize('{"Group__c":"Account1"}', Sb_NpspItem__mdt.class); System.debug('json metadata done'); } catch (Exception e) { System.debug('json metadata ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Group__c';
try { System.assertEquals(r.Group__c, 'Account1'); System.debug('json metadata text last eq passes'); } catch (Exception e) { System.debug('json metadata text last eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Sb_NpspItem__mdt r = new Sb_NpspItem__mdt();
try { r = (Sb_NpspItem__mdt) JSON.deserialize('{"Group__c":"Account1"}', Sb_NpspItem__mdt.class); System.debug('json metadata done'); } catch (Exception e) { System.debug('json metadata ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Group__c';
try { System.assertNotEquals(r.Group__c, 'Account1'); System.debug('json metadata text last ne passes'); } catch (Exception e) { System.debug('json metadata text last ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Sb_NpspItem__mdt r = new Sb_NpspItem__mdt();
try { r = (Sb_NpspItem__mdt) JSON.deserialize('{"Group__c":"Account1"}', Sb_NpspItem__mdt.class); System.debug('json metadata done'); } catch (Exception e) { System.debug('json metadata ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Group__c';
try { System.assertEquals(r.Group__c, 'other'); System.debug('json metadata other eq passes'); } catch (Exception e) { System.debug('json metadata other eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Sb_NpspItem__mdt r = new Sb_NpspItem__mdt();
try { r = (Sb_NpspItem__mdt) JSON.deserialize('{"Group__c":"Account1"}', Sb_NpspItem__mdt.class); System.debug('json metadata done'); } catch (Exception e) { System.debug('json metadata ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Group__c';
try { System.assertNotEquals(r.Group__c, 'other'); System.debug('json metadata other ne passes'); } catch (Exception e) { System.debug('json metadata other ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Sb_NpspItem__mdt r = new Sb_NpspItem__mdt();
try { r = (Sb_NpspItem__mdt) JSON.deserialize('{"Group__c":"Account1"}', Sb_NpspItem__mdt.class); System.debug('json metadata done'); } catch (Exception e) { System.debug('json metadata ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Group__c';
try { System.assertEquals('other', r.Group__c); System.debug('json metadata other first eq passes'); } catch (Exception e) { System.debug('json metadata other first eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Sb_NpspItem__mdt r = new Sb_NpspItem__mdt();
try { r = (Sb_NpspItem__mdt) JSON.deserialize('{"Group__c":"Account1"}', Sb_NpspItem__mdt.class); System.debug('json metadata done'); } catch (Exception e) { System.debug('json metadata ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Group__c';
try { System.assertNotEquals('other', r.Group__c); System.debug('json metadata other first ne passes'); } catch (Exception e) { System.debug('json metadata other first ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Sb_NpspItem__mdt r = new Sb_NpspItem__mdt();
try { r = (Sb_NpspItem__mdt) JSON.deserialize('{"Group__c":"Account1"}', Sb_NpspItem__mdt.class); System.debug('json metadata done'); } catch (Exception e) { System.debug('json metadata ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Group__c';
try { System.assertEquals(r.get(f), 'Account1'); System.debug('json metadata get eq passes'); } catch (Exception e) { System.debug('json metadata get eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Sb_NpspItem__mdt r = new Sb_NpspItem__mdt();
try { r = (Sb_NpspItem__mdt) JSON.deserialize('{"Group__c":"Account1"}', Sb_NpspItem__mdt.class); System.debug('json metadata done'); } catch (Exception e) { System.debug('json metadata ' + e.getTypeName() + ': ' + e.getMessage()); }
String f = 'Group__c';
try { System.assertNotEquals(r.get(f), 'Account1'); System.debug('json metadata get ne passes'); } catch (Exception e) { System.debug('json metadata get ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Contact a = new Contact();
Contact b = new Contact();
a.put('AccountId', 'some text');
b.put('AccountId', 'other text');
try { System.assertEquals(a.AccountId, b.AccountId); System.debug('two passes'); } catch (Exception e) { System.debug('two ' + e.getTypeName() + ': ' + e.getMessage()); }
