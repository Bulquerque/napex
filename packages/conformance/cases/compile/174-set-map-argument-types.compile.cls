// Values of other types given to Set and Map methods.
public class Sb_SmSetHoldsOther {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Integer>().contains('5');
    }
}
// next class
public class Sb_SmSetAddsOther {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<String>().add(5);
    }
}
// next class
public class Sb_SmSetAddsWider {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Integer>().add(l);
    }
}
// next class
public class Sb_SmSetAddsNarrower {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Long>().add(i);
    }
}
// next class
public class Sb_SmSetRemovesObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<String>().remove(o);
    }
}
// next class
public class Sb_SmSetRemovesRecord {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Account>().remove(c);
    }
}
// next class
public class Sb_SmSetHoldsId {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<String>().contains(id);
    }
}
// next class
public class Sb_SmSetHoldsString {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Id>().contains(s);
    }
}
// next class
public class Sb_SmSetHoldsSObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Account>().contains(so);
    }
}
// next class
public class Sb_SmSetHoldsNull {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Integer>().contains(null);
    }
}
// next class
public class Sb_SmSetAllOther {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Integer>().containsAll(new List<String>());
    }
}
// next class
public class Sb_SmSetAllOtherSet {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Integer>().addAll(new Set<String>());
    }
}
// next class
public class Sb_SmSetAllObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<String>().containsAll(new List<Object>());
    }
}
// next class
public class Sb_SmSetAllIntoObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Object>().addAll(new List<String>());
    }
}
// next class
public class Sb_SmSetAllId {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Id>().addAll(new List<String>());
    }
}
// next class
public class Sb_SmSetAllString {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<String>().containsAll(new List<Id>());
    }
}
// next class
public class Sb_SmSetAllNarrower {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Long>().addAll(new List<Integer>());
    }
}
// next class
public class Sb_SmSetAllSub {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<SObject>().addAll(new List<Account>());
    }
}
// next class
public class Sb_SmSetAllSuper {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Account>().addAll(new List<SObject>());
    }
}
// next class
public class Sb_SmSetRetainOther {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Integer>().retainAll(new List<String>());
    }
}
// next class
public class Sb_SmSetRemoveOther {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Integer>().removeAll(new List<String>());
    }
}
// next class
public class Sb_SmSetAllNotCollection {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Integer>().addAll(5);
    }
}
// next class
public class Sb_SmListAllOther {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Integer>().addAll(new List<String>());
    }
}
// next class
public class Sb_SmListAllSet {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<String>().addAll(new Set<Integer>());
    }
}
// next class
public class Sb_SmListAllId {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<String>().addAll(new List<Id>());
    }
}
// next class
public class Sb_SmListAllString {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Id>().addAll(new List<String>());
    }
}
// next class
public class Sb_SmListAllObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<String>().addAll(new List<Object>());
    }
}
// next class
public class Sb_SmListAllIntoObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Object>().addAll(new List<String>());
    }
}
// next class
public class Sb_SmListAllNarrower {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Long>().addAll(new List<Integer>());
    }
}
// next class
public class Sb_SmListAllSub {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<SObject>().addAll(new List<Account>());
    }
}
// next class
public class Sb_SmListAllSuper {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Account>().addAll(new List<SObject>());
    }
}
// next class
public class Sb_SmListAllRecord {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Account>().addAll(new List<Contact>());
    }
}
// next class
public class Sb_SmMapGetOther {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, Integer>().get(5);
    }
}
// next class
public class Sb_SmMapGetId {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, Integer>().get(id);
    }
}
// next class
public class Sb_SmMapGetObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, Integer>().get(o);
    }
}
// next class
public class Sb_SmMapGetString {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<Id, Account>().get(s);
    }
}
// next class
public class Sb_SmMapGetNull {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<Integer, Integer>().get(null);
    }
}
// next class
public class Sb_SmMapGetNarrower {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<Long, Integer>().get(i);
    }
}
// next class
public class Sb_SmMapGetAnyKey {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<Object, Object>().get(i);
    }
}
// next class
public class Sb_SmMapHasOther {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, Integer>().containsKey(5);
    }
}
// next class
public class Sb_SmMapRemoveOther {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, Integer>().remove(5);
    }
}
// next class
public class Sb_SmMapPutKey {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, Integer>().put(5, 5);
    }
}
// next class
public class Sb_SmMapPutValue {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, Integer>().put('a', '5');
    }
}
// next class
public class Sb_SmMapPutWider {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, Integer>().put('a', l);
    }
}
// next class
public class Sb_SmMapPutId {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, Integer>().put(id, i);
    }
}
// next class
public class Sb_SmMapPutSObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<Id, Account>().put(s, so);
    }
}
// next class
public class Sb_SmMapPutRecord {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<Id, Account>().put(id, c);
    }
}
// next class
public class Sb_SmMapAllValue {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, Integer>().putAll(new Map<String, String>());
    }
}
// next class
public class Sb_SmMapAllKey {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, Integer>().putAll(new Map<Id, Integer>());
    }
}
// next class
public class Sb_SmMapAllSub {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, SObject>().putAll(new Map<Id, Account>());
    }
}
// next class
public class Sb_SmMapAllSuper {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<Id, Account>().putAll(new Map<Id, SObject>());
    }
}
// next class
public class Sb_SmMapAllRecords {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<Id, Account>().putAll(new List<Account>());
    }
}
// next class
public class Sb_SmMapAllContacts {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<Id, Account>().putAll(new List<Contact>());
    }
}
// next class
public class Sb_SmMapAllSObjects {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<Id, Account>().putAll(new List<SObject>());
    }
}
// next class
public class Sb_SmMapAllStrings {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<Id, SObject>().putAll(new List<String>());
    }
}
// next class
public class Sb_SmSetContainsAllId {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Id>().containsAll(new List<String>());
    }
}
// next class
public class Sb_SmSetRetainAllId {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Id>().retainAll(new List<String>());
    }
}
// next class
public class Sb_SmSetRemoveAllId {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Id>().removeAll(new List<String>());
    }
}
// next class
public class Sb_SmSetRemoveAllObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Object>().removeAll(new List<String>());
    }
}
// next class
public class Sb_SmSetRetainAllObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Object>().retainAll(new Set<String>());
    }
}
// next class
public class Sb_SmSetContainsAllObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Object>().containsAll(new List<String>());
    }
}
// next class
public class Sb_SmSetRemoveAllNarrower {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Long>().removeAll(new List<Integer>());
    }
}
// next class
public class Sb_SmSetRetainAllSub {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<SObject>().retainAll(new List<Account>());
    }
}
// next class
public class Sb_SmSetRemoveAllSuper {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Account>().removeAll(new List<SObject>());
    }
}
// next class
public class Sb_SmSetAllDecimalInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Decimal>().addAll(new List<Integer>());
    }
}
// next class
public class Sb_SmSetAllIntegerLong {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Integer>().addAll(new List<Long>());
    }
}
// next class
public class Sb_SmSetAllDatetimeDate {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Datetime>().addAll(new List<Date>());
    }
}
// next class
public class Sb_SmSetAllObjects {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Object>().addAll(new List<Object>());
    }
}
// next class
public class Sb_SmSetAllObjectRecords {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Object>().addAll(new Set<Account>());
    }
}
// next class
public class Sb_SmSetAllOtherRecords {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Account>().addAll(new List<Contact>());
    }
}
// next class
public class Sb_SmListAllDatetimeDate {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Datetime>().addAll(new List<Date>());
    }
}
// next class
public class Sb_SmListAllDoubleDecimal {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Double>().addAll(new List<Decimal>());
    }
}
// next class
public class Sb_SmListAllObjectSObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<SObject>().addAll(new List<Object>());
    }
}
// next class
public class Sb_SmListAllNested {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<List<String>>().addAll(new List<List<Id>>());
    }
}
// next class
public class Sb_SmListAllSetId {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<String>().addAll(new Set<Id>());
    }
}
// next class
public class Sb_SmListAllSetObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Object>().addAll(new Set<String>());
    }
}
// next class
public class Sb_SmListAllSetRecords {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<SObject>().addAll(new Set<Account>());
    }
}
// next class
public class Sb_SmListAllSetSuper {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Account>().addAll(new Set<SObject>());
    }
}
// next class
public class Sb_SmMapAllObjectValue {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, Object>().putAll(new Map<String, String>());
    }
}
// next class
public class Sb_SmMapAllStringId {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, String>().putAll(new Map<Id, Id>());
    }
}
// next class
public class Sb_SmMapAllIdKey {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<Id, Account>().putAll(new Map<String, Account>());
    }
}
// next class
public class Sb_SmMapAllNarrower {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, Long>().putAll(new Map<String, Integer>());
    }
}
// next class
public class Sb_SmMapAllSObjectValue {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, SObject>().putAll(new Map<String, Account>());
    }
}
// next class
public class Sb_SmMapAllObjectKey {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<Object, Integer>().putAll(new Map<String, Integer>());
    }
}
// next class
public class Sb_SmMapAllIntegerList {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, Integer>().putAll(new List<Integer>());
    }
}
// next class
public class Sb_SmMapAllRecordsIntoSObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<Id, SObject>().putAll(new List<Account>());
    }
}
// next class
public class Sb_SmMapAllRecordsStringKey {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<String, Account>().putAll(new List<Account>());
    }
}
// next class
public class Sb_SmMapAllStringList {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Map<Id, String>().putAll(new List<Account>());
    }
}
