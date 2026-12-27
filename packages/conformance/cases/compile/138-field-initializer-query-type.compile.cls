// A class field that starts with a query of the wrong type.
public class FieldQueryToText {
    String a = [SELECT Id FROM Account LIMIT 1];
}
// next class
public class FieldQueryListOfOtherObject {
    List<Contact> a = [SELECT Id FROM Account];
}
// next class
public class FieldStaticQueryListOfOtherObject {
    static final List<Contact> a =
        [SELECT Id FROM Account];
}
// next class
public class FieldQueryOtherObject {
    Contact a = [SELECT Id FROM Account LIMIT 1];
}
// next class
public class FieldCountToText {
    String a = [SELECT COUNT() FROM Account];
}
// next class
public class FieldQueryToNumber {
    Integer a = [SELECT Id FROM Account LIMIT 1];
}
// next class
public class FieldQueryListToText {
    List<String> a = [SELECT Id FROM Account];
}
