// ! takes only a Boolean: a number, text, null, an Object, a record, an enum or nothing is refused (issue 374).
public class Sb_NotInteger {
    public static void run() {
        Boolean b = !1;
    }
}
// next class
public class Sb_NotLong {
    public static void run() {
        Boolean b = !1L;
    }
}
// next class
public class Sb_NotDecimal {
    public static void run() {
        Boolean b = !1.5;
    }
}
// next class
public class Sb_NotDouble {
    public static void run() {
        Double d = 1; Boolean b = !d;
    }
}
// next class
public class Sb_NotString {
    public static void run() {
        Boolean b = !'a';
    }
}
// next class
public class Sb_NotId {
    public static void run() {
        Id i; Boolean b = !i;
    }
}
// next class
public class Sb_NotDate {
    public static void run() {
        Boolean b = !Date.today();
    }
}
// next class
public class Sb_NotNull {
    public static void run() {
        Boolean b = !null;
    }
}
// next class
public class Sb_NotObject {
    public static void run() {
        Object o = true; Boolean b = !o;
    }
}
// next class
public class Sb_NotAccount {
    public static void run() {
        Account a = new Account(); Boolean b = !a;
    }
}
// next class
public class Sb_NotSObject {
    public static void run() {
        SObject a; Boolean b = !a;
    }
}
// next class
public class Sb_NotPlatformEnum {
    public static void run() {
        Boolean b = !LoggingLevel.WARN;
    }
}
// next class
public class Sb_NotVoid {
    public static void run() {
        Boolean b = !System.debug('a');
    }
}
// next class
public class Sb_NotList {
    public static void run() {
        Boolean b = !new List<Boolean>();
    }
}
// next class
public class Sb_NotMap {
    public static void run() {
        Boolean b = !new Map<String, Boolean>();
    }
}
// next class
public class Sb_NotTextField {
    public static void run() {
        Account a = new Account(); Boolean b = !a.Name;
    }
}
// next class
public class Sb_NotBlob {
    public static void run() {
        Boolean b = !Blob.valueOf('a');
    }
}
// next class
public class Sb_NotTypeLiteral {
    public static void run() {
        Boolean b = !String.class;
    }
}
// next class
public class Sb_NotCastObject {
    public static void run() {
        Boolean b = !(Object) true;
    }
}
// next class
public class Sb_NotSObjectGet {
    public static void run() {
        Account a = new Account(); Boolean b = !a.get('Name');
    }
}
// next class
public class Sb_NotDmlFailure {
    public static void run() {
        Boolean b = !new DmlException();
    }
}
// next class
public class Sb_NotUserEnum {
    public enum Color { RED }
    public static void run() {
        Boolean b = !Color.RED;
    }
}
// next class
public class Sb_NotUserClass {
    public static void run() {
        Boolean b = !new Sb_NotUserClass();
    }
}
