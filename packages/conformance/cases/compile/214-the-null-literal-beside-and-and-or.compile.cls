// The null literal beside && and ||: the org words these as a comparison of the two types, the other side Boolean or not.
public class Sb_NilOneAndNull {
    public static void run() {
        Boolean b = 1 && null;
    }
}
// next class
public class Sb_NilNullAndString {
    public static void run() {
        Boolean b = null && 'a';
    }
}
// next class
public class Sb_NilObjectAndNull {
    public static void run() {
        Object o = true; Boolean b = o && null;
    }
}
// next class
public class Sb_NilNullOrObject {
    public static void run() {
        Object o = true; Boolean b = null || o;
    }
}
// next class
public class Sb_NilEnumAndNull {
    public static void run() {
        Boolean b = LoggingLevel.WARN && null;
    }
}
// next class
public class Sb_NilRecordAndNull {
    public static void run() {
        Account a; Boolean b = a && null;
    }
}
// next class
public class Sb_NilListAndNull {
    public static void run() {
        Boolean b = new List<Integer>() && null;
    }
}
// next class
public class Sb_NilVoidAndNull {
    public static void run() {
        Boolean b = System.debug('a') && null;
    }
}
// next class
public class Sb_NilNullAndParens {
    public static void run() {
        Boolean b = true && (null);
    }
}
// next class
public class Sb_NilNullTernary {
    public static void run() {
        Boolean x = true; Boolean b = true && (x ? null : null);
    }
}
// next class
public class Sb_NilNullCoalesce {
    public static void run() {
        Boolean b = true && (null ?? null);
    }
}
// next class
public class Sb_NilNullCast {
    public static void run() {
        Boolean b = true && (Boolean) null;
    }
}
// next class
public class Sb_NilNullObjectCast {
    public static void run() {
        Boolean b = true && (Object) null;
    }
}
// next class
public class Sb_NilNotNullAnd {
    public static void run() {
        Boolean b = !(null && true);
    }
}
// next class
public class Sb_NilOwn {
    public static void run() {
        Boolean b = new Sb_NilOwn() && null;
    }
}
