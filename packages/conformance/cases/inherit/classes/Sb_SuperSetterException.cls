public class Sb_SuperSetterException extends Exception {
    public override void setMessage(String text) {
        System.debug('setMessage ' + text);
    }

    public override void initCause(Exception why) {
        System.debug('initCause');
    }

    public void force(String text) {
        super.setMessage(text);
    }
}
