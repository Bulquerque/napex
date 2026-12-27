// What a subclass of an exception with constructors of its own gets: the inherited ones, by new and by super().
class Sb_RootException extends Exception {
    public String made = 'none';
    public Sb_RootException(Integer code) {
        made = 'root code';
    }
    public Sb_RootException(Integer code, Integer other) {
        made = 'root pair';
    }
}
class Sb_PlainException extends Sb_RootException {}
class Sb_WrappedException extends Sb_RootException {
    public Sb_WrappedException(Exception cause, List<Object> items) {
        super(cause.getMessage(), cause);
    }
}
void show(Sb_RootException e) {
    System.debug(e.made);
    System.debug(e.getMessage());
    System.debug(e.getCause() == null ? 'no cause' : e.getCause().getMessage());
}
class Sb_AnyException extends Exception {
    public String made = 'none';
    public Sb_AnyException(Object value) {
        made = 'any';
    }
}
class Sb_UnderAnyException extends Sb_AnyException {}
class Sb_OverAnyException extends Sb_AnyException {
    public Sb_OverAnyException(Integer code) {
        super('passed up');
    }
}
MathException cause = new MathException('inner');
show(new Sb_WrappedException(cause, null));
show(new Sb_PlainException());
show(new Sb_PlainException('text'));
show(new Sb_PlainException(cause));
show(new Sb_PlainException('both', cause));
show(new Sb_RootException(cause));
show(new Sb_RootException('both', cause));
show(new Sb_RootException(1));
show(new Sb_RootException(1, 2));
System.debug(new Sb_UnderAnyException('text').made);
System.debug(new Sb_UnderAnyException('text').getMessage());
System.debug(new Sb_UnderAnyException(cause).made);
System.debug(new Sb_OverAnyException(1).made);
System.debug(new Sb_OverAnyException(1).getMessage());
