// A value of another type than the elements, given to a List method: whether the class compiles.
public class Sb_LsText {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Integer>().contains('5');
    }
}
// next class
public class Sb_LsInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<String>().contains(5);
    }
}
// next class
public class Sb_LsWider {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Integer>().contains(5L);
    }
}
// next class
public class Sb_LsDecimal {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Integer>().indexOf(5.0);
    }
}
// next class
public class Sb_LsObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Integer>().indexOf(o);
    }
}
// next class
public class Sb_LsList {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Account>().contains(new List<String>());
    }
}
// next class
public class Sb_LsRecord {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Account>().indexOf(new Contact());
    }
}
// next class
public class Sb_LsAddText {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Integer>().add('5');
    }
}
// next class
public class Sb_LsAddAtText {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Integer>().add(0, '5');
    }
}
// next class
public class Sb_LsSetText {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Integer>().set(0, '5');
    }
}
// next class
public class Sb_LsAddObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<String>().add(o);
    }
}
// next class
public class Sb_LsAddIndexLong {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<String>().add(l, 'a');
    }
}
// next class
public class Sb_LsGetText {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<String>().get('0');
    }
}
// next class
public class Sb_LsGetLong {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<String>().get(l);
    }
}
// next class
public class Sb_LsRemoveText {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<String>().remove('0');
    }
}
// next class
public class Sb_LsLongHoldsInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Long>().contains(i);
    }
}
// next class
public class Sb_LsLongAddsInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Long>().add(i);
    }
}
// next class
public class Sb_LsDecimalHoldsInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Decimal>().contains(i);
    }
}
// next class
public class Sb_LsDecimalHoldsLong {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Decimal>().add(l);
    }
}
// next class
public class Sb_LsDecimalHoldsDouble {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Decimal>().contains(dbl);
    }
}
// next class
public class Sb_LsDoubleHoldsInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Double>().contains(i);
    }
}
// next class
public class Sb_LsDoubleHoldsDecimal {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Double>().contains(dec);
    }
}
// next class
public class Sb_LsIntegerHoldsNull {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Integer>().contains(null);
    }
}
// next class
public class Sb_LsIntegerAddsNull {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Integer>().add(null);
    }
}
// next class
public class Sb_LsStringHoldsId {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<String>().contains(id);
    }
}
// next class
public class Sb_LsStringAddsId {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<String>().add(id);
    }
}
// next class
public class Sb_LsIdHoldsString {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Id>().contains(s);
    }
}
// next class
public class Sb_LsIdAddsString {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Id>().add(s);
    }
}
// next class
public class Sb_LsIdHoldsInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Id>().contains(i);
    }
}
// next class
public class Sb_LsStringHoldsObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<String>().contains(o);
    }
}
// next class
public class Sb_LsObjectHoldsInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Object>().contains(i);
    }
}
// next class
public class Sb_LsObjectAddsRecord {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Object>().add(a);
    }
}
// next class
public class Sb_LsSObjectHoldsAccount {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<SObject>().contains(a);
    }
}
// next class
public class Sb_LsSObjectHoldsObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<SObject>().contains(o);
    }
}
// next class
public class Sb_LsSObjectHoldsString {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<SObject>().contains(s);
    }
}
// next class
public class Sb_LsAccountHoldsSObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Account>().contains(so);
    }
}
// next class
public class Sb_LsAccountAddsSObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Account>().add(so);
    }
}
// next class
public class Sb_LsAccountAddsContact {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Account>().add(c);
    }
}
// next class
public class Sb_LsAccountHoldsNull {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Account>().indexOf(null);
    }
}
// next class
public class Sb_LsDatetimeHoldsDate {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Datetime>().contains(d);
    }
}
// next class
public class Sb_LsDateHoldsDatetime {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Date>().contains(dt);
    }
}
// next class
public class Sb_LsNestedStringId {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<List<String>>().contains(new List<Id>());
    }
}
// next class
public class Sb_LsNestedSObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<List<SObject>>().add(new List<Account>());
    }
}
// next class
public class Sb_LsNestedObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<List<Object>>().add(new List<String>());
    }
}
// next class
public class Sb_LsNestedOther {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<List<Integer>>().add(new List<String>());
    }
}
// next class
public class Sb_LsListHoldsSet {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<List<String>>().contains(new Set<String>());
    }
}
// next class
public class Sb_LsDoubleAddsLong {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Double>().add(l);
    }
}
// next class
public class Sb_LsIntegerHoldsDouble {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Integer>().add(dbl);
    }
}
// next class
public class Sb_LsMapElementValue {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Map<String, Object>>().add(new Map<String, String>());
    }
}
// next class
public class Sb_LsMapElementKey {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Map<String, Object>>().add(new Map<Id, Object>());
    }
}
// next class
public class Sb_LsExceptionHoldsSubtype {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Exception>().add(new DmlException());
    }
}
// next class
public class Sb_LsDmlHoldsException {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<DmlException>().add((Exception) null);
    }
}
// next class
public class Sb_LsTypeHoldsClass {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Type>().add(Account.class);
    }
}
// next class
public class Sb_LsTypeHoldsToken {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Type>().add((SObjectType) null);
    }
}
// next class
public class Sb_LsTokenHoldsClass {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<SObjectType>().add(Account.class);
    }
}
// next class
public class Sb_LsScalarBooleanHoldsText {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Boolean>().add(s);
    }
}
// next class
public class Sb_LsBlobHoldsText {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Blob>().add(s);
    }
}
// next class
public class Sb_LsObjectHoldsList {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Object>().add(new List<String>());
    }
}
// next class
public class Sb_LsSObjectHoldsList {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<SObject>().add(new List<Account>());
    }
}
// next class
public class Sb_LsAggregateHoldsSObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<SObject>().add((AggregateResult) null);
    }
}
// next class
public class Sb_LsAggregateListHoldsSObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<AggregateResult>().add(so);
    }
}
// next class
public class Sb_LsNestedRecordOfSObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<List<Account>>().add(new List<SObject>());
    }
}
// next class
public class Sb_LsNestedObjectsInStrings {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<List<String>>().add(new List<Object>());
    }
}
// next class
public class Sb_LsCloneRecord {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Account>().add(a.clone());
    }
}
// next class
public class Sb_LsCloneRecordFlags {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Account>().add(a.clone(false, true));
    }
}
// next class
public class Sb_LsCloneSObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Account>().add(so.clone());
    }
}
// next class
public class Sb_LsQueryAll {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Account>().addAll(Database.query('SELECT Id FROM Account'));
    }
}
// next class
public class Sb_LsQueryOne {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Account>().add(Database.query('SELECT Id FROM Account')[0]);
    }
}
// next class
public class Sb_LsQuerySet {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Account>().addAll(Database.query('SELECT Id FROM Account'));
    }
}
// next class
public class Sb_LsChildRows {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Contact>().addAll(a.Contacts);
    }
}
// next class
public class Sb_LsChildRowsSet {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Contact>().addAll(a.Contacts);
    }
}
