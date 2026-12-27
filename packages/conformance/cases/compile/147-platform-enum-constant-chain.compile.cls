// A constant of a platform enum read, written or called through another constant.
public class Sb_EcChain {
    public static void run() {
        Object o = LoggingLevel.WARN.ERROR;
    }
}
// next class
public class Sb_EcChainCase {
    public static void run() {
        Object o = logginglevel.warn.error;
    }
}
// next class
public class Sb_EcChainQualified {
    public static void run() {
        Object o = System.LoggingLevel.WARN.ERROR;
    }
}
// next class
public class Sb_EcChainSelf {
    public static void run() {
        Object o = LoggingLevel.WARN.WARN;
    }
}
// next class
public class Sb_EcChainThree {
    public static void run() {
        Object o = LoggingLevel.WARN.ERROR.INFO;
    }
}
// next class
public class Sb_EcChainSchema {
    public static void run() {
        Object o = Schema.DisplayType.STRING.BOOLEAN;
    }
}
// next class
public class Sb_EcChainSchemaBare {
    public static void run() {
        Object o = DisplayType.STRING.BOOLEAN;
    }
}
// next class
public class Sb_EcChainDom {
    public static void run() {
        Object o = Dom.XmlNodeType.TEXT.ELEMENT;
    }
}
// next class
public class Sb_EcChainConnect {
    public static void run() {
        Object o = ConnectApi.CalloutStatus.Disabled.Enabled;
    }
}
// next class
public class Sb_EcChainPages {
    public static void run() {
        Object o = ApexPages.Severity.ERROR.FATAL;
    }
}
// next class
public class Sb_EcChainNoSuch {
    public static void run() {
        Object o = LoggingLevel.WARN.nope;
    }
}
// next class
public class Sb_EcChainArgument {
    public static void run() {
        System.debug(LoggingLevel.WARN.ERROR);
    }
}
// next class
public class Sb_EcChainReceiver {
    public static void run() {
        String s = LoggingLevel.WARN.ERROR.name();
    }
}
// next class
public class Sb_EcChainStore {
    public static void run() {
        LoggingLevel.WARN.ERROR = LoggingLevel.INFO;
    }
}
// next class
public class Sb_EcConstantStore {
    public static void run() {
        LoggingLevel.WARN = LoggingLevel.ERROR;
    }
}
