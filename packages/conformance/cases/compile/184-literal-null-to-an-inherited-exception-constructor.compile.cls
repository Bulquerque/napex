public class Sb_InheritedNullNew {
    public class OwnException extends Exception {}
    public static void run() {
        Object made = new OwnException(null);
    }
}
// next class
public class Sb_InheritedNullSuper {
    public virtual class BaseException extends Exception {}
    public class OwnException extends BaseException {
        public OwnException(Integer code) {
            super(null);
        }
    }
}
// next class
public class Sb_InheritedCauseSuper {
    public virtual class BaseException extends Exception {}
    public class OwnException extends BaseException {
        public OwnException(Integer code) {
            super((Exception) null);
        }
    }
}
