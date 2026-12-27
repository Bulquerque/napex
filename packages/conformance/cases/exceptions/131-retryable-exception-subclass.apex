// A class that extends EventBus.RetryableException.
Exc_AgainException none = new Exc_AgainException();
Exc_AgainException text = new Exc_AgainException('again');
for (Exception e : new List<Exception>{ none, text }) {
    System.debug(e.getTypeName());
    System.debug(e.getMessage());
    System.debug(e);
    System.debug(e instanceof EventBus.RetryableException);
}
try {
    throw text;
} catch (EventBus.RetryableException e) {
    System.debug('caught as the parent ' + e.getTypeName());
}
