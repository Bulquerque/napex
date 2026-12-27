public class Sb_PlatformCauseCast {
    public static void run() {
        Object made = new MathException((Exception) null);
    }
}
// next class
public class Sb_PlatformCauseVariable {
    public static void run(Exception cause) {
        Object made = new MathException(cause);
    }
}
// next class
public class Sb_PlatformCauseSubtype {
    public static void run(MathException cause) {
        Object made = new MathException(cause);
    }
}
// next class
public class Sb_PlatformTextAndCause {
    public static void run(String text, Exception cause) {
        Object made = new MathException(text, cause);
        made = new MathException((String) null, (Exception) null);
    }
}
// next class
public class Sb_PlatformCauseOfAnother {
    public static void run(Exception cause) {
        Object made = new DmlException(cause);
    }
}
// next class
public class Sb_PlatformNoArguments {
    public static void run(String text) {
        Object made = new MathException();
        made = new MathException(text);
    }
}
// next class
public class Sb_OwnCauseVariable {
    public class OwnException extends Exception {}
    public static void run(Exception cause, MathException thrown) {
        Object made = new OwnException(cause);
        made = new OwnException(thrown);
    }
}
// next class
public class Sb_OwnCauseCast {
    public class OwnException extends Exception {}
    public static void run(Exception cause, String text) {
        Object made = new OwnException((Exception) null);
    }
}
// next class
public class Sb_SuperCauseCast {
    public class OwnException extends Exception {
        public OwnException(Integer code) {
            super((Exception) null);
        }
    }
}
// next class
public class Sb_SuperCauseVariable {
    public class OwnException extends Exception {
        public OwnException(Exception cause, Integer code) {
            super(cause);
        }
    }
}
// next class
public class Sb_SuperText {
    public class OwnException extends Exception {
        public OwnException(Integer code) {
            super((String) null);
        }
    }
}
// next class
public class Sb_SuperTextAndCause {
    public class OwnException extends Exception {
        public OwnException(Exception cause, Integer code) {
            super('text', cause);
        }
    }
}
// next class
public class Sb_ThisCauseCast {
    public class OwnException extends Exception {
        public OwnException(Integer code) {
            this((Exception) null);
        }
    }
}
// next class
public class Sb_ThisCauseVariable {
    public class OwnException extends Exception {
        public OwnException(Exception cause, Integer code) {
            this(cause);
        }
    }
}
// next class
public class Sb_SuperLiteralNull {
    public class OwnException extends Exception {
        public OwnException(Integer code) {
            super(null);
        }
    }
}
// next class
public class Sb_SuperNothing {
    public class OwnException extends Exception {
        public OwnException(Integer code) {
            super();
        }
    }
}
// next class
public class Sb_SuperNumber {
    public class OwnException extends Exception {
        public OwnException(Integer code) {
            super(code);
        }
    }
}
// next class
public class Sb_SuperTwoTexts {
    public class OwnException extends Exception {
        public OwnException(Integer code) {
            super('a', 'b');
        }
    }
}
// next class
public class Sb_SuperTwoNulls {
    public class OwnException extends Exception {
        public OwnException(Integer code) {
            super(null, null);
        }
    }
}
