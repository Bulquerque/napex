// EventBus.RetryableException: its constructors, names and messages, and catching it.
EventBus.RetryableException none = new EventBus.RetryableException();
EventBus.RetryableException text = new EventBus.RetryableException('again');
EventBus.RetryableException nulled = new EventBus.RetryableException((String) null);
EventBus.RetryableException cause = new EventBus.RetryableException(text);
EventBus.RetryableException both = new EventBus.RetryableException('both', text);
for (Exception e : new List<Exception>{ none, text, nulled, cause, both }) {
    System.debug(e.getTypeName());
    System.debug(e.getMessage());
    System.debug(e);
    System.debug(e.getCause());
    System.debug(e.getLineNumber());
}
Object o = text;
System.debug(o instanceof Exception);
System.debug(o instanceof EventBus.RetryableException);
System.debug(o instanceof HandledException);
try {
    throw text;
} catch (Exception e) {
    System.debug('Exception caught ' + e.getTypeName() + ' ' + e.getMessage());
}
try {
    throw new EventBus.RetryableException('thrown');
} catch (MathException e) {
    System.debug('wrong');
} catch (EventBus.RetryableException e) {
    System.debug('own type caught ' + e.getMessage() + ' ' + e.getLineNumber());
    System.debug(e.getStackTraceString());
}
text.setMessage('changed');
System.debug(text.getMessage());
text.initCause(none);
System.debug(text.getCause().getTypeName());
System.debug(EventBus.RetryableException.class);
System.debug(Type.forName('EventBus.RetryableException'));
System.debug(Type.forName('EventBus', 'RetryableException'));
