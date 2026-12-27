// Which problem a class reports when a field and a method each hold a wrong type.
public class FieldBeforeMethod {
    Integer a = 'one';
    void run() {
        Boolean b = 2;
    }
}
// next class
public class MethodBeforeField {
    void run() {
        Boolean b = 2;
    }
    Integer a = 'one';
}
// next class
public class FieldAfterInitBlock {
    {
        Boolean b = 2;
    }
    Integer a = 'one';
}
