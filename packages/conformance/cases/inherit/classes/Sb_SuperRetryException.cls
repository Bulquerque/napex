public class Sb_SuperRetryException extends EventBus.RetryableException {
    public void show() {
        System.debug(super.getTypeName());
        super.setMessage('retry');
        System.debug(super.getMessage());
        System.debug(super.toString());
    }
}
