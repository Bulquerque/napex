// A static name a platform type does not have, and an enum constant read through a value.
public class Sb_WkStringStatic {
    public static void run() {
        String.nope();
    }
}
// next class
public class Sb_WkSObjectStatic {
    public static void run() {
        SObject.nope();
    }
}
// next class
public class Sb_WkLocationStatic {
    public static void run() {
        Location.nope();
    }
}
// next class
public class Sb_WkAddressStatic {
    public static void run() {
        Address.nope();
    }
}
// next class
public class Sb_WkFormulaStatic {
    public static void run() {
        Formula.nope(1, 'a');
    }
}
// next class
public class Sb_WkEnumLocal {
    public static Object run(LoggingLevel level) {
        return level.ERROR;
    }
}
// next class
public class Sb_WkEnumCase {
    public static Object run(LoggingLevel level) {
        return level.error;
    }
}
// next class
public class Sb_WkOwnEnumLocal {
    public enum Color { RED }
    public static Object run(Color value) {
        return value.red;
    }
}
