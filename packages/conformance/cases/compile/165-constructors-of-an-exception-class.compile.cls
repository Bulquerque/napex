// Which constructor calls and declarations an exception class refuses at compile time.
public class Sb_CtorRedeclaresText {
    public class OwnException extends Exception {
        public OwnException(String message) {}
    }
}
// next class
public class Sb_CtorRedeclaresNone {
    public class OwnException extends Exception {
        public OwnException() {}
    }
}
// next class
public class Sb_CtorNoFit {
    public class OwnException extends Exception {
        public OwnException(Integer code) {}
    }
    public static void run() {
        Object made = new OwnException(true);
    }
}
// next class
public class Sb_CtorChainNoFit {
    public class OwnException extends Exception {
        public OwnException(Integer code) {
            this(true);
        }
    }
}
// next class
public class Sb_CtorChainItself {
    public class OwnException extends Exception {
        public OwnException(Integer code) {
            this(code);
        }
    }
}
// next class
public class Sb_CtorSuperNoFit {
    public virtual class RootException extends Exception {
        public RootException(Integer code) {}
    }
    public class OwnException extends RootException {
        public OwnException(Integer code) {
            super(true);
        }
    }
}
// next class
public class Sb_CtorRedeclaresCause {
    public class OwnException extends Exception {
        public OwnException(Exception cause) {}
    }
}
// next class
public class Sb_CtorRedeclaresBoth {
    public class OwnException extends Exception {
        public OwnException(String message, Exception cause) {}
    }
}
// next class
public class Sb_CtorRedeclaresNarrower {
    public class OwnException extends Exception {
        public OwnException(MathException cause) {}
    }
}
// next class
public class Sb_CtorSubclassRedeclares {
    public virtual class RootException extends Exception {}
    public class OwnException extends RootException {
        public OwnException(String message) {}
    }
}
// next class
public class Sb_CtorNotInherited {
    public virtual class RootException extends Exception {
        public RootException(Integer code) {}
    }
    public class OwnException extends RootException {}
    public static void run() {
        Object made = new OwnException(1);
    }
}
// next class
public class Sb_CtorNoFitTwo {
    public class OwnException extends Exception {}
    public static void run() {
        Object made = new OwnException(1, 'a');
    }
}
