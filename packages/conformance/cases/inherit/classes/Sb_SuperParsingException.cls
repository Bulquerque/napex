public class Sb_SuperParsingException extends Sb_SuperAwareException {
    public Sb_SuperParsingException(String message, Integer code) {
        super(message, code);
    }

    public String text() {
        return super.toString();
    }

    public String type() {
        return super.getTypeName();
    }

    public override String kind() {
        return 'Parsing';
    }

    public String inherited() {
        return super.getMessage();
    }
}
