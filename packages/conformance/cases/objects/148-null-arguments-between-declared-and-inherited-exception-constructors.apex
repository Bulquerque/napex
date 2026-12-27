// Nulls of a type, and nulls beside a typed argument, between an exception's declared constructors and the inherited ones.
class Sb_NumberedException extends Exception {
    public String made = 'inherited';
    public Sb_NumberedException(Integer code) {
        made = 'code';
    }
}
class Sb_ListedException extends Exception {
    public String made = 'inherited';
    public Sb_ListedException(Exception cause, List<Object> items) {
        made = 'listed';
    }
}
class Sb_ForwardedException extends Exception {
    public Sb_ForwardedException(Integer code, Integer other) {
        this((String) null, (Exception) null);
    }
}
class Sb_ObjectedException extends Exception {
    public String made = 'inherited';
    public Sb_ObjectedException(Object value) {
        made = 'object';
    }
}
class Sb_KeyedException extends Exception {
    public String made = 'inherited';
    public Sb_KeyedException(Id key) {
        made = 'key';
    }
}
class Sb_NarrowedException extends Exception {
    public String made = 'inherited';
    public Sb_NarrowedException(MathException cause) {
        made = 'math';
    }
}
void number(Sb_NumberedException e) {
    System.debug(e.made);
    System.debug(e.getMessage());
}
void listed(Sb_ListedException e) {
    System.debug(e.made);
    System.debug(e.getMessage());
}
String text = null;
Exception none = null;
Integer code = null;
number(new Sb_NumberedException(text));
number(new Sb_NumberedException(none));
number(new Sb_NumberedException(code));
listed(new Sb_ListedException(text, none));
listed(new Sb_ListedException(none, (List<Object>) null));
listed(new Sb_ListedException('m', null));
listed(new Sb_ListedException(null, new MathException('inner')));
System.debug(new Sb_ForwardedException(1, 2).getMessage());
number(new Sb_NumberedException(null));
listed(new Sb_ListedException(null, null));
System.debug(new Sb_ObjectedException('text').made);
System.debug(new Sb_ObjectedException(new MathException('inner')).made);
System.debug(new Sb_ObjectedException(1).made);
System.debug(new Sb_ObjectedException(null).made);
try {
    System.debug(new Sb_KeyedException('text').made);
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
System.debug(new Sb_KeyedException(UserInfo.getUserId()).made);
System.debug(new Sb_NarrowedException(new MathException('inner')).made);
System.debug(new Sb_NarrowedException((Exception) new MathException('inner')).made);
System.debug(new Sb_NarrowedException(none).made);
