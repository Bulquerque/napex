public class Sb_SuperBelowException extends Sb_SuperBetweenException {
    public Sb_SuperBelowException(String text, Integer code) {
        super();
        super.setMessage(text);
    }

    public override String getMessage() {
        return 'below ' + super.getMessage();
    }

    public override String toString() {
        return 'below text ' + super.getMessage();
    }

    public String type() {
        return super.getTypeName();
    }

    public String platformText() {
        return super.toString();
    }
}
