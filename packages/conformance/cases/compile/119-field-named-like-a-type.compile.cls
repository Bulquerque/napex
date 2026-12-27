// What a name means that is both a field of the class and a type.
public class Sb_NmStaticCall {
    private final String formula = 'a';
    public static void run() {
        Formula.builder();
    }
}
// next class
public class Sb_NmInstanceCall {
    private final String formula = 'a';
    public void run() {
        Formula.builder();
    }
}
// next class
public class Sb_NmStaticField {
    private static String formula;
    public static void run() {
        Formula.builder();
    }
}
// next class
public class Sb_NmStaticProperty {
    private String formula { get; set; }
    public static void run() {
        Formula.builder();
    }
}
// next class
public class Sb_NmStaticLocal {
    public static void run() {
        String formula = 'a';
        Formula.builder();
    }
}
// next class
public class Sb_NmStaticParameter {
    public static void run(String formula) {
        Formula.builder();
    }
}
// next class
public class Sb_NmStaticReadsField {
    private final String formula = 'a';
    public static String run() {
        return formula;
    }
}
// next class
public class Sb_NmStaticCallsOnField {
    private final String formula = 'a';
    public static Integer run() {
        return formula.length();
    }
}
// next class
public class Sb_NmStaticReadsOther {
    private String word = 'a';
    public static String run() {
        return word;
    }
}
// next class
public class Sb_NmStaticCallsOnOther {
    private String word = 'a';
    public static Integer run() {
        return word.length();
    }
}
// next class
public class Sb_NmStaticWritesOther {
    private String word = 'a';
    public static void run() {
        word = 'b';
    }
}
// next class
public class Sb_NmStaticMemberOfOther {
    private Account word;
    public static String run() {
        return word.Name;
    }
}
// next class
public class Sb_NmStaticBlock {
    private final String formula = 'a';
    static {
        Formula.builder();
    }
}
// next class
public class Sb_NmStaticInitializer {
    private final String formula = 'a';
    private static Object built = Formula.builder();
}
// next class
public class Sb_NmInstanceInitializer {
    private final String formula = 'a';
    private Object built = Formula.builder();
}
// next class
public class Sb_NmConstructorChain {
    private final String formula = 'a';
    public Sb_NmConstructorChain() {
        this(Formula.builder());
    }
    public Sb_NmConstructorChain(Object built) {
    }
}
// next class
public class Sb_NmInner {
    private final String formula = 'a';
    public class Part {
        public void run() {
            Formula.builder();
        }
    }
}
// next class
public class Sb_NmInnerReadsOther {
    private String word = 'a';
    public class Part {
        public String run() {
            return word;
        }
    }
}
// next class
public class Sb_NmInnerStaticField {
    private static String formula;
    public class Part {
        public void run() {
            Formula.builder();
        }
    }
}
// next class
public class Sb_NmInherited {
    public virtual class Base {
        protected String formula;
    }
    public class Child extends Base {
        public void run() {
            Formula.builder();
        }
    }
}
// next class
public class Sb_NmStaticEnum {
    private LoggingLevel loggingLevel;
    public static Object run() {
        return LoggingLevel.ERROR;
    }
}
// next class
public class Sb_NmInstanceEnum {
    private LoggingLevel loggingLevel;
    public Object run() {
        return LoggingLevel.ERROR;
    }
}
// next class
public class Sb_NmStaticObject {
    private Account account;
    public static Object run() {
        return Account.SObjectType;
    }
}
// next class
public class Sb_NmInstanceObject {
    private Account account;
    public Object run() {
        return Account.SObjectType;
    }
}
// next class
public class Sb_NmStaticToken {
    private Account account;
    public static Object run() {
        return Account.Name;
    }
}
// next class
public class Sb_NmStaticNamespace {
    private String schema;
    public static Object run() {
        return Schema.Account.SObjectType;
    }
}
// next class
public class Sb_NmStaticOwnClass {
    private String helper;
    public static Integer run() {
        return Helper.one();
    }
    public class Helper {
        public Integer one() {
            return 1;
        }
    }
}
// next class
public class Sb_NmStaticOwnEnum {
    private Color color;
    public static Object run() {
        return Color.RED;
    }
    public enum Color { RED }
}
// next class
public class Sb_NmInstanceOwnEnum {
    private Color color;
    public Object run() {
        return Color.RED;
    }
    public enum Color { RED }
}
// next class
public class Sb_NmOwnInitializer {
    private LoggingLevel loggingLevel = LoggingLevel.WARN;
}
// next class
public class Sb_NmOwnStaticInitializer {
    private static LoggingLevel loggingLevel = LoggingLevel.WARN;
}
// next class
public class Sb_NmLaterField {
    private Integer first = second;
    private Integer second = 1;
}
// next class
public class Sb_NmLaterStaticField {
    private static Integer first = second;
    private static Integer second = 1;
}
// next class
public class Sb_NmStaticFromInstanceField {
    private Integer first = second;
    private static Integer second = 1;
}
// next class
public class Sb_NmInstanceFromStaticField {
    private Integer first = 1;
    private static Integer second = first;
}
// next class
public class Sb_NmOwnNameFromInstance {
    public Integer one() {
        return 1;
    }
    public Integer run() {
        return Sb_NmOwnNameFromInstance.one();
    }
}
// next class
public class Sb_NmOwnNameFromStatic {
    public Integer one(Integer a, String b) {
        return 1;
    }
    public static Integer run() {
        return Sb_NmOwnNameFromStatic.one(1, 'b');
    }
}
// next class
public class Sb_NmOtherNameFromInstance {
    public Integer run() {
        return Helper.one();
    }
    public class Helper {
        public Integer one() {
            return 1;
        }
    }
}
// next class
public class Sb_NmBaseNameFromInstance {
    public virtual class Base {
        public Integer one() {
            return 1;
        }
    }
    public class Child extends Base {
        public Integer run() {
            return Base.one();
        }
    }
}
// next class
public class Sb_NmOuterNameFromPart {
    public Integer one() {
        return 1;
    }
    public class Part {
        public Integer run() {
            return Sb_NmOuterNameFromPart.one();
        }
    }
}
// next class
public class Sb_NmOwnInstanceUnqualified {
    public Integer one() {
        return 1;
    }
    public static Integer run() {
        return one();
    }
}
// next class
public class Sb_NmLaterFieldOfTypeName {
    private Object first = LoggingLevel.WARN;
    private LoggingLevel loggingLevel;
}
// next class
public class Sb_NmLaterStaticOfTypeName {
    private static Object first = LoggingLevel.WARN;
    private static LoggingLevel loggingLevel;
}
// next class
public class Sb_NmLaterStaticOfOwnEnum {
    private static Object first = Color.RED;
    private static Color color;
    public enum Color { RED }
}
// next class
public class Sb_NmLaterStaticOfObject {
    private static Object first = Account.SObjectType;
    private static Account account;
}
// next class
public class Sb_NmLaterInstanceFromStatic {
    private static Object first = LoggingLevel.WARN;
    private LoggingLevel loggingLevel;
}
// next class
public class Sb_NmStaticLabel {
    private String label;
    public static String run() {
        return Label.Sb_Format;
    }
}
// next class
public class Sb_NmStaticLabelCall {
    private String label;
    public static Boolean run() {
        return Label.Sb_Format.startsWith('a');
    }
}
