public class Sb_SuperOverException extends Exception {
    public override String getMessage() {
        return 'message[' + super.getMessage() + ']';
    }

    public override void setMessage(String text) {
        System.debug('setMessage ' + text);
        super.setMessage('set ' + text);
    }

    public override Exception getCause() {
        System.debug('getCause');
        return super.getCause();
    }

    public override void initCause(Exception why) {
        System.debug('initCause ' + why.getMessage());
        super.initCause(why);
    }

    public override String getStackTraceString() {
        return 'trace[' + super.getStackTraceString() + ']';
    }

    public override Integer getLineNumber() {
        return super.getLineNumber() + 1000;
    }

    public override String toString() {
        return 'text[' + super.getMessage() + ']';
    }
}
