// System.hashCode and System.equals by number of arguments, and hashCode called on a primitive.
public class HashNoArgument {
    Integer a = System.hashCode();
}
// next class
public class HashTwoArguments {
    Integer a = System.hashCode(1, 2);
}
// next class
public class EqualsOneArgument {
    Boolean a = System.equals(1);
}
// next class
public class HashToText {
    void run() {
        String a = System.hashCode(1);
    }
}
// next class
public class IntegerHash {
    Integer five = 5;
    Integer a = five.hashCode();
}
// next class
public class IntegerEquals {
    Integer five = 5;
    Boolean a = five.equals(5);
}
// next class
public class LongEquals {
    Long five = 5;
    Boolean a = five.equals(5L);
}
// next class
public class EqualsNoArgument {
    Boolean a = System.equals();
}
// next class
public class EqualsThreeArguments {
    Boolean a = System.equals(1, 2, 3);
}
