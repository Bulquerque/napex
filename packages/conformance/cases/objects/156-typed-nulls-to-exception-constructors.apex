// A null of a declared type given to the constructors every exception has, by new, super() and this().
public class Sb_BareException extends Exception {}
public class Sb_UpException extends Sb_BareException {
    public Sb_UpException(Integer code) {
        super((Exception) null);
    }
    public Sb_UpException(Boolean flag) {
        super((String) null);
    }
    public Sb_UpException(Date day) {
        this((Exception) null);
    }
    public Sb_UpException(Time clock) {
        this((String) null);
    }
}
void show(Exception e) {
    System.debug(e.getMessage());
    System.debug(e.getCause() == null ? 'no cause' : e.getCause().getMessage());
}
Exception cause = null;
String message = null;
show(new MathException((Exception) null));
show(new MathException((String) null));
show(new MathException((MathException) null));
show(new MathException(cause));
show(new MathException(message));
show(new Sb_BareException((Exception) null));
show(new Sb_BareException((String) null));
show(new Sb_BareException((MathException) null));
show(new Sb_BareException(cause));
show(new Sb_BareException(message));
show(new Sb_UpException(1));
show(new Sb_UpException(true));
show(new Sb_UpException(Date.newInstance(2026, 1, 2)));
show(new Sb_UpException(Time.newInstance(1, 2, 3, 4)));
show(new MathException('text', (Exception) null));
show(new MathException((String) null, (Exception) null));
show(new Sb_BareException('text', (Exception) null));
MathException real = new MathException('inner');
show(new MathException((String) null, real));
show(new Sb_BareException((String) null, real));
show(new DmlException((String) null));
show(new ListException(message));
show(new CalloutException(message));
show(new QueryException(message));
show(new HandledException(message));
