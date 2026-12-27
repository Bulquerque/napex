// Where a constant of a platform enum does not fit, now that it is read as a value of its enum.
public class Sb_EtString {
    public static void run() {
        String s = LoggingLevel.WARN;
    }
}
// next class
public class Sb_EtInteger {
    public static void run() {
        Integer i = LoggingLevel.WARN;
    }
}
// next class
public class Sb_EtBoolean {
    public static void run() {
        Boolean b = LoggingLevel.WARN;
    }
}
// next class
public class Sb_EtOtherEnum {
    public static void run() {
        Dom.XmlNodeType t = LoggingLevel.WARN;
    }
}
// next class
public class Sb_EtQualifiedString {
    public static void run() {
        String s = System.LoggingLevel.WARN;
    }
}
// next class
public class Sb_EtDomString {
    public static void run() {
        String s = Dom.XmlNodeType.TEXT;
    }
}
// next class
public class Sb_EtArgument {
    static void take(String s) {}
    public static void run() {
        take(LoggingLevel.WARN);
    }
}
// next class
public class Sb_EtEqualsString {
    public static void run() {
        Boolean b = LoggingLevel.WARN == 'WARN';
    }
}
// next class
public class Sb_EtEqualsInteger {
    public static void run() {
        Boolean b = LoggingLevel.WARN != 1;
    }
}
// next class
public class Sb_EtEqualsOtherEnum {
    public static void run() {
        Boolean b = LoggingLevel.WARN == Dom.XmlNodeType.TEXT;
    }
}
// next class
public class Sb_EtLess {
    public static void run() {
        Boolean b = LoggingLevel.WARN < LoggingLevel.ERROR;
    }
}
// next class
public class Sb_EtIf {
    public static void run() {
        if (LoggingLevel.WARN) {}
    }
}
// next class
public class Sb_EtVariable {
    public static void run() {
        LoggingLevel l = LoggingLevel.WARN; String s = l;
    }
}
// next class
public class Sb_EtVariableEquals {
    public static void run() {
        LoggingLevel l = LoggingLevel.WARN; Boolean b = l == 'WARN';
    }
}
