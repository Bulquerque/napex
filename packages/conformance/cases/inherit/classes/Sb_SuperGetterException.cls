public class Sb_SuperGetterException extends Exception {
    public override String getMessage() {
        return 'overridden';
    }

    public String text() {
        return super.toString();
    }

    public String raw() {
        return super.getMessage();
    }
}
