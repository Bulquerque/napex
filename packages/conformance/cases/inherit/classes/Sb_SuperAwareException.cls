public abstract class Sb_SuperAwareException extends Exception {
    public final String message;

    public Sb_SuperAwareException(String message, Integer code) {
        super.setMessage(message);
        System.debug(super.getMessage());
        this.message = message;
    }

    public override String getMessage() {
        return this.kind() + ' Error: ' + this.message;
    }

    public virtual override String toString() {
        return this.getMessage();
    }

    public String raw() {
        return super.getMessage();
    }

    public abstract String kind();
}
