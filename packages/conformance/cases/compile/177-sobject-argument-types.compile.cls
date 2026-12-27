// Values of other types given to SObject methods.
public class Sb_SoGetInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        so.get(5);
    }
}
// next class
public class Sb_SoGetObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        so.get(o);
    }
}
// next class
public class Sb_SoGetId {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        so.get(id);
    }
}
// next class
public class Sb_SoPutFieldInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        so.put(5, 'x');
    }
}
// next class
public class Sb_SoPutValueInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        so.put('Name', 5);
    }
}
// next class
public class Sb_SoIsSetObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        so.isSet(o);
    }
}
// next class
public class Sb_SoGetSObjectInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        so.getSObject(5);
    }
}
// next class
public class Sb_SoGetSObjectsObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        so.getSObjects(o);
    }
}
// next class
public class Sb_SoPutSObjectText {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        so.putSObject('Owner', 'x');
    }
}
// next class
public class Sb_SoPutSObjectRecord {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        a.putSObject('Owner', new User());
    }
}
// next class
public class Sb_SoAddErrorInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        so.addError(5);
    }
}
// next class
public class Sb_SoAddErrorObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        so.addError(o);
    }
}
// next class
public class Sb_SoAddErrorId {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        so.addError(id);
    }
}
// next class
public class Sb_SoAddErrorTextText {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        so.addError('a', 'b');
    }
}
// next class
public class Sb_SoAddErrorFieldInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        so.addError((SObjectField) null, 5);
    }
}
// next class
public class Sb_SoCloneText {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        so.clone('a');
    }
}
// next class
public class Sb_SoOptionsText {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        so.setOptions('a');
    }
}
// next class
public class Sb_SoRecordGetInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        a.get(5);
    }
}
// next class
public class Sb_SoRecordAddErrorObject {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        a.addError(o);
    }
}
// next class
public class Sb_SoRecordEquals {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        a.equals(c);
    }
}
