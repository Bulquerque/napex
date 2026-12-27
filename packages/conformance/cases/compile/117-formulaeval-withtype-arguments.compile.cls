public class Sb_FxTypeLiteralNull {
    public static void run() {
        Formula.builder().withType(null);
    }
}
// next class
public class Sb_FxTypeObject {
    public static void run() {
        Object type = Account.class;
        Formula.builder().withType(type);
    }
}
// next class
public class Sb_FxTypeString {
    public static void run() {
        Formula.builder().withType('Account');
    }
}
// next class
public class Sb_FxTypeSObject {
    public static void run() {
        Formula.builder().withType(new Account());
    }
}
// next class
public class Sb_FxTypeDescribe {
    public static void run() {
        Formula.builder().withType(Account.SObjectType).withType(Account.class).withType(Sb_Formula__c.SObjectType);
    }
}
