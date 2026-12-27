// Methods called on a constant of a platform enum.
public class Sb_EmNope {
    public static void run() {
        LoggingLevel.WARN.nope();
    }
}
// next class
public class Sb_EmQualifiedNope {
    public static void run() {
        System.LoggingLevel.WARN.nope();
    }
}
// next class
public class Sb_EmDomNope {
    public static void run() {
        Dom.XmlNodeType.TEXT.nope();
    }
}
// next class
public class Sb_EmValues {
    public static void run() {
        Object o = LoggingLevel.WARN.values();
    }
}
// next class
public class Sb_EmValueOf {
    public static void run() {
        Object o = LoggingLevel.WARN.valueOf('ERROR');
    }
}
// next class
public class Sb_EmNameArgument {
    public static void run() {
        Object o = LoggingLevel.WARN.name(1);
    }
}
// next class
public class Sb_EmNameType {
    public static void run() {
        Integer i = LoggingLevel.WARN.name();
    }
}
// next class
public class Sb_EmOrdinalType {
    public static void run() {
        String s = LoggingLevel.WARN.ordinal();
    }
}
// next class
public class Sb_EmClone {
    public static void run() {
        Object o = LoggingLevel.WARN.clone();
    }
}
// next class
public class Sb_EmAddError {
    public static void run() {
        LoggingLevel.WARN.addError('x');
    }
}
