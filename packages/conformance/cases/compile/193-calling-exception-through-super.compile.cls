public class Sb_SuperMissingException extends Exception {
    public void run() {
        super.nope();
    }
}
// next class
public class Sb_SuperGetArgumentException extends Exception {
    public void run() {
        super.getMessage('a');
    }
}
// next class
public class Sb_SuperSetNothingException extends Exception {
    public void run() {
        super.setMessage();
    }
}
// next class
public class Sb_SuperSetNumberException extends Exception {
    public void run() {
        super.setMessage(1);
    }
}
// next class
public class Sb_SuperCauseTextException extends Exception {
    public void run() {
        super.initCause('a');
    }
}
// next class
public class Sb_SuperMessageNumberException extends Exception {
    public void run() {
        Integer n = super.getMessage();
    }
}
// next class
public class Sb_SuperVoidValueException extends Exception {
    public void run() {
        String s = super.setMessage('a');
    }
}
// next class
public class Sb_SuperTypeNumberException extends Exception {
    public void run() {
        Integer n = super.getTypeName();
    }
}
// next class
public class Sb_SuperStackNumberException extends Exception {
    public void run() {
        Integer n = super.getStackTraceString();
    }
}
// next class
public class Sb_SuperCauseNumberException extends Exception {
    public void run() {
        Integer n = super.getCause();
    }
}
// next class
public class Sb_SuperToStringNumberException extends Exception {
    public void run() {
        Integer n = super.toString();
    }
}
// next class
public class Sb_SuperInStaticException extends Exception {
    public static void run() {
        super.getMessage();
    }
}
// next class
public class Sb_SuperInStaticSetException extends Exception {
    public static void run() {
        super.setMessage('a');
    }
}
// next class
public class Sb_SuperUpperCaseException extends Exception {
    public void run() {
        SUPER.SetMessage('a'); String s = Super.GETMESSAGE();
    }
}
// next class
public class Sb_LeafMissing {
    public virtual class Sb_MiddleException extends Exception {
    }
    public class Sb_LeafMissingException extends Sb_MiddleException {
        public void run() {
            super.nope();
        }
    }
}
// next class
public class Sb_WrongReturnException extends Exception {
    public override Integer getMessage() {
        return 1;
    }
}
// next class
public class Sb_PrivateOverException extends Exception {
    private override String getMessage() {
        return 'a';
    }
}
// next class
public virtual class Sb_PlainOver {
    public override String toString() {
        return super.toString();
    }
}
// next class
public class Sb_PlainSuper {
    public void run() {
        super.toString();
    }
}
// next class
public virtual class Sb_PlainParent {
    public virtual void run() {}
}
// next class
public class Sb_PlainStatic extends Sb_PlainParent {
    public static void go() {
        super.run();
    }
}
// next class
public class Sb_LeafNumber {
    public virtual class MiddleException extends Exception {}
    public class LeafException extends MiddleException {
        public void run() {
            Integer n = super.getMessage();
        }
    }
}
