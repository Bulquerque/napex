public class Sb_SuperPlainException extends Exception {
    public String which() {
        return super.getMessage();
    }

    public void rename(String text) {
        super.setMessage(text);
    }

    public void show() {
        System.debug(super.getMessage());
        System.debug(super.getCause());
        System.debug(super.getTypeName());
        System.debug(super.getStackTraceString());
        System.debug(super.getLineNumber());
        System.debug(super.toString());
    }

    public void cause(Exception why) {
        super.initCause(why);
    }
}
