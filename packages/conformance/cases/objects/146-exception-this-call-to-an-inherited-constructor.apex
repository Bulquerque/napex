// this(message, cause) in a constructor of the same arity, in an exception class, reaches the constructor every exception has.
class Sb_RefusedException extends Exception {
    public final List<Object> unsent;
    public Sb_RefusedException(Exception cause, List<Object> unsent) {
        this(cause.getMessage(), cause);
        this.unsent = unsent;
    }
}
MathException cause = new MathException('inner');
Sb_RefusedException e = new Sb_RefusedException(cause, new List<Object>{ 'a', 1 });
System.debug(e.getMessage());
System.debug(e.getCause().getMessage());
System.debug(e.getCause() === cause);
System.debug(e.unsent);
System.debug(e.getTypeName());
System.debug(e.getLineNumber());
Sb_RefusedException direct = new Sb_RefusedException('outer', cause);
System.debug(direct.getMessage());
System.debug(direct.getCause().getMessage());
System.debug(direct.unsent);
try {
    throw new Sb_RefusedException(cause, null);
} catch (Sb_RefusedException caught) {
    System.debug(caught.getMessage());
    System.debug(caught.unsent);
    System.debug(caught.getLineNumber());
}
