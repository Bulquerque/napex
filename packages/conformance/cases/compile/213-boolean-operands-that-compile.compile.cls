// The Boolean operands that compile: fields, calls, ternaries, casts, elements and nulls held in Booleans.
public class Sb_OkField {
    public static void run() {
        User u = new User(); Boolean b = !u.IsActive && u.IsActive || !u.IsActive;
    }
}
// next class
public class Sb_OkParent {
    public static void run() {
        Contact c = new Contact(); Boolean b = !c.Account.IsDeleted && true;
    }
}
// next class
public class Sb_OkMethod {
    public static void run() {
        Boolean b = !String.isBlank('a') && 'a'.startsWith('a') || !new List<Integer>().isEmpty();
    }
}
// next class
public class Sb_OkTernary {
    public static void run() {
        Boolean x = true; Boolean b = !(x ? false : true) && (x ? x : null) || (x ? null : x);
    }
}
// next class
public class Sb_OkCast {
    public static void run() {
        Object o = true; Boolean b = !(Boolean) o && (Boolean) o || (Boolean) null;
    }
}
// next class
public class Sb_OkNullVariable {
    public static void run() {
        Boolean x = null; Boolean b = !x && x || x;
    }
}
// next class
public class Sb_OkMapGet {
    public static void run() {
        Map<String, Boolean> m = new Map<String, Boolean>(); Boolean b = !m.get('a') && m.get('b');
    }
}
// next class
public class Sb_OkIndex {
    public static void run() {
        List<Boolean> l = new List<Boolean>(); Boolean b = !l[0] || l.get(1) && l.remove(0);
    }
}
// next class
public class Sb_OkSetCalls {
    public static void run() {
        Set<Id> s = new Set<Id>(); Boolean b = !s.add(null) && s.contains(null);
    }
}
// next class
public class Sb_OkCoalesce {
    public static void run() {
        Boolean x; Boolean b = !(x ?? false) && (x ?? x);
    }
}
// next class
public class Sb_OkSafeNav {
    public static void run() {
        String s; Boolean b = !s?.contains('a') && true;
    }
}
// next class
public class Sb_OkInstanceOfAndCompare {
    public static void run() {
        Object o; Boolean b = !(o instanceof String) && 1 < 2 || 1 == 2 && o != null && o !== o;
    }
}
// next class
public class Sb_OkBitwise {
    public static void run() {
        Boolean x = true; Boolean b = !(x & x) && (x | x) || (x ^ x);
    }
}
// next class
public class Sb_OkAssignment {
    public static void run() {
        Boolean x; Boolean b = !(x = true) && (x &= true) || (x |= false);
    }
}
// next class
public class Sb_OkPrimitive {
    public static void run() {
        Boolean x = Boolean.valueOf('true'); Boolean b = !x && Boolean.valueOf(x);
    }
}
// next class
public class Sb_OkEquals {
    public static void run() {
        Boolean b = !'a'.equals('b') && LoggingLevel.WARN.equals(null);
    }
}
// next class
public class Sb_OkTest {
    public static void run() {
        Boolean b = !Test.isRunningTest() && !System.isBatch() || Schema.SObjectType.Account.isAccessible();
    }
}
// next class
public class Sb_OkJson {
    public static void run() {
        Boolean b = !(Boolean) JSON.deserialize('true', Boolean.class) && true;
    }
}
// next class
public class Sb_OkOwn {
    static Boolean flag;
    Boolean instanceFlag;
    static Boolean prop { get; set; }
    static Boolean yes() { return true; }
    public static void run() {
        Boolean b = !yes() && flag || !Sb_OkOwn.flag && new Sb_OkOwn().instanceFlag && prop;
    }
}
