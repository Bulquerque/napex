// The value a class field starts with has the wrong type: instance, static, final, several on one line, an inner class, and a value on a later line.
public class FieldInstanceText {
    String a = Math.mod(7, 4);
}
// next class
public class FieldStaticText {
    static String a = 1;
}
// next class
public class FieldFinalText {
    final String a = 1;
}
// next class
public class FieldStaticFinalNumber {
    private static final Integer A = 'one';
}
// next class
public class FieldSecondDeclarator {
    Integer a = 1,
        b = 'two';
}
// next class
public class FieldValueOnLaterLine {
    Integer a =
        'one';
}
// next class
public class FieldInNestedClass {
    public class Nested {
        Boolean a = 1;
    }
}
// next class
public class FieldDecimalInInteger {
    Integer a = 1.5;
}
// next class
public class FieldOtherClass {
    public class One {}
    public class Two {}
    One a = new Two();
}
// next class
public class FieldDowncast {
    public virtual class Parent {}
    public class Child extends Parent {}
    Child c = new Parent();
}
