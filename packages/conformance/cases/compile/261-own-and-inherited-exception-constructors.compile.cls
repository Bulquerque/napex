// The constructors a user's exception has, under Exception and under EventBus.RetryableException, and two arguments of other types.
public class Sb_OwnEveryForm {
    public class OwnException extends Exception {}
    public static void run(Exception cause) {
        Object made = new OwnException();
        made = new OwnException('x');
        made = new OwnException(cause);
        made = new OwnException('x', cause);
    }
}
// next class
public class Sb_RetryEveryForm {
    public class OwnException extends EventBus.RetryableException {}
    public static void run(Exception cause) {
        Object made = new OwnException();
        made = new OwnException('x');
        made = new OwnException(cause);
        made = new OwnException('x', cause);
    }
}
// next class
public class Sb_OwnNumber {
    public class OwnException extends Exception {}
    public static void run() {
        Object made = new OwnException(1);
    }
}
// next class
public class Sb_MathTwoTexts {
    public static void run() {
        Object made = new MathException('a', 'b');
    }
}
// next class
public class Sb_QualifiedMathNumber {
    public static void run() {
        Object made = new System.MathException(1);
    }
}
// next class
public class Sb_LowerNoData {
    public static void run() {
        Object made = new nodatafoundexception();
    }
}
// next class
public class Sb_QualifiedNoData {
    public static void run() {
        Object made = new System.NoDataFoundException();
    }
}
