// && and || take only Booleans on both sides: what the org refuses of each, null and Object included.
public class Sb_AndRightInteger {
    public static void run() {
        Boolean b = true && 1;
    }
}
// next class
public class Sb_OrRightInteger {
    public static void run() {
        Boolean b = true || 1;
    }
}
// next class
public class Sb_AndLeftInteger {
    public static void run() {
        Boolean b = 1 && true;
    }
}
// next class
public class Sb_OrLeftInteger {
    public static void run() {
        Boolean b = 1 || true;
    }
}
// next class
public class Sb_AndRightEnum {
    public static void run() {
        Boolean b = true && LoggingLevel.WARN;
    }
}
// next class
public class Sb_OrLeftString {
    public static void run() {
        Boolean b = 'a' || true;
    }
}
// next class
public class Sb_AndRightNull {
    public static void run() {
        Boolean b = true && null;
    }
}
// next class
public class Sb_AndLeftNull {
    public static void run() {
        Boolean b = null && true;
    }
}
// next class
public class Sb_OrRightNull {
    public static void run() {
        Boolean b = false || null;
    }
}
// next class
public class Sb_OrBothNull {
    public static void run() {
        Boolean b = null || null;
    }
}
// next class
public class Sb_AndRightObject {
    public static void run() {
        Object o = true; Boolean b = true && o;
    }
}
// next class
public class Sb_OrLeftObject {
    public static void run() {
        Object o = true; Boolean b = o || true;
    }
}
// next class
public class Sb_AndRightVoid {
    public static void run() {
        Boolean b = true && System.debug('a');
    }
}
// next class
public class Sb_OrRightSObject {
    public static void run() {
        SObject a; Boolean b = true || a;
    }
}
// next class
public class Sb_AndRightList {
    public static void run() {
        Boolean b = true && new List<Boolean>();
    }
}
// next class
public class Sb_OrRightDecimal {
    public static void run() {
        Boolean b = true || 1.5;
    }
}
// next class
public class Sb_AndRightTextField {
    public static void run() {
        Account a = new Account(); Boolean b = true && a.Name;
    }
}
// next class
public class Sb_OrRightGet {
    public static void run() {
        Account a = new Account(); Boolean b = true || a.get('IsDeleted');
    }
}
// next class
public class Sb_AndRightDate {
    public static void run() {
        Boolean b = true && Date.today();
    }
}
// next class
public class Sb_AndRightUserClass {
    public static void run() {
        Boolean b = true && new Sb_AndRightUserClass();
    }
}
