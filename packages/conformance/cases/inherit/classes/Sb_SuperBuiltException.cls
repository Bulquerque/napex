public class Sb_SuperBuiltException extends Exception {
    public Sb_SuperBuiltException(String text, Integer code) {
        System.debug(super.getMessage());
        System.debug(super.getCause());
        System.debug(super.getTypeName());
        System.debug(super.getStackTraceString());
        System.debug(super.getLineNumber());
        System.debug(super.toString());
        super.setMessage(text);
        System.debug(super.getMessage());
        System.debug(super.toString());
        super.initCause(new MathException('why'));
        System.debug(super.getCause().getMessage());
        System.debug(this.getMessage());
    }
}
