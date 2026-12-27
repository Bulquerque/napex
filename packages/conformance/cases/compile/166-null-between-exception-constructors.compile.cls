// A literal null between an exception's declared constructors and the inherited ones.
public class Sb_CtorNullOne {
    public class OwnException extends Exception {
        public OwnException(Integer code) {}
    }
    public static void run() {
        Object made = new OwnException(null);
    }
}
// next class
public class Sb_CtorNullBoth {
    public class OwnException extends Exception {
        public OwnException(Exception cause, List<Object> items) {}
    }
    public static void run() {
        Object made = new OwnException(null, null);
    }
}
// next class
public class Sb_CtorNullChain {
    public class OwnException extends Exception {
        public OwnException(Integer code, Integer other) {
            this(null, null);
        }
    }
}
// next class
public class Sb_CtorNullText {
    public class OwnException extends Exception {
        public OwnException(Exception cause, List<Object> items) {
            this(cause.getMessage(), null);
        }
    }
}
