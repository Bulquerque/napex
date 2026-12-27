public class Sb_VoidCauseException extends Exception {
    public override void initCause(Exception cause) {
        super.initCause(cause);
    }
}
// next class
public class Sb_CauseValueException extends Exception {
    public void run() {
        Exception made = super.initCause(new MathException());
    }
}
// next class
public class Sb_CauseValueCaller {
    public void run(MathException thrown) {
        Exception made = thrown.initCause(new MathException());
    }
}
// next class
public virtual class Sb_OverMiddleException extends Exception {
    public override String getMessage() {
        return 'middle';
    }
}
// next class
public class Sb_BareLeaf {
    public virtual class Sb_OpenMiddleException extends Exception {}
    public class Sb_BareLeafException extends Sb_OpenMiddleException {
        public String getMessage() {
            return 'leaf';
        }
    }
}
// next class
public class Sb_OtherSignatureException extends Exception {
    public void setMessage(Integer code) {
        super.setMessage(String.valueOf(code));
    }
}
