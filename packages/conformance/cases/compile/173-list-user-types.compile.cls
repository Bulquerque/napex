// Instances of the project's own classes given to List methods.
public class Sb_UaListOfBaseHoldsSub {
    public interface Face {}
    public virtual class Base {}
    public class Sub extends Base implements Face {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Base>().contains(new Sub());
    }
}
// next class
public class Sb_UaListOfSubHoldsBase {
    public interface Face {}
    public virtual class Base {}
    public class Sub extends Base implements Face {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Sub>().contains(new Base());
    }
}
// next class
public class Sb_UaListOfSubAddsBase {
    public interface Face {}
    public virtual class Base {}
    public class Sub extends Base implements Face {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Sub>().add(new Base());
    }
}
// next class
public class Sb_UaListOfBaseHoldsOther {
    public virtual class Base {}
    public class Other {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Base>().contains(new Other());
    }
}
// next class
public class Sb_UaListOfFaceHoldsSub {
    public interface Face {}
    public virtual class Base {}
    public class Sub extends Base implements Face {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Face>().contains(new Sub());
    }
}
// next class
public class Sb_UaListOfSubHoldsFace {
    public interface Face {}
    public virtual class Base {}
    public class Sub extends Base implements Face {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Sub>().contains((Face) null);
    }
}
// next class
public class Sb_UaListOfOtherHoldsFace {
    public interface Face {}
    public class Other {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Other>().contains((Face) null);
    }
}
// next class
public class Sb_UaListOfOtherHoldsString {
    public class Other {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Other>().contains(s);
    }
}
// next class
public class Sb_UaListOfStringHoldsOther {
    public class Other {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<String>().contains(new Other());
    }
}
// next class
public class Sb_UaListOfAccountHoldsOther {
    public class Other {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Account>().contains(new Other());
    }
}
// next class
public class Sb_UaListOfFaceHoldsBase {
    public interface Face {}
    public virtual class Base {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Face>().contains(new Base());
    }
}
// next class
public class Sb_UaListOfSObjectHoldsOther {
    public class Other {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<SObject>().contains(new Other());
    }
}
// next class
public class Sb_UaListOfExceptionHoldsOwn {
    public class MineException extends Exception {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Exception>().add((MineException) null);
    }
}
// next class
public class Sb_UaSetBaseAllSub {
    public interface Face {}
    public virtual class Base {}
    public class Sub extends Base implements Face {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Base>().addAll(new List<Sub>());
    }
}
// next class
public class Sb_UaSetSubAllBase {
    public interface Face {}
    public virtual class Base {}
    public class Sub extends Base implements Face {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Sub>().addAll(new List<Base>());
    }
}
// next class
public class Sb_UaSetFaceAllSub {
    public interface Face {}
    public virtual class Base {}
    public class Sub extends Base implements Face {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new Set<Face>().addAll(new List<Sub>());
    }
}
// next class
public class Sb_UaListBaseAllSub {
    public interface Face {}
    public virtual class Base {}
    public class Sub extends Base implements Face {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Base>().addAll(new List<Sub>());
    }
}
// next class
public class Sb_UaListSubAllBase {
    public interface Face {}
    public virtual class Base {}
    public class Sub extends Base implements Face {}
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new List<Sub>().addAll(new List<Base>());
    }
}
