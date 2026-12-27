// Values of other types given to the methods of a formula builder.
public class Sb_FxFormulaInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        Formula.builder().withFormula(5);
    }
}
// next class
public class Sb_FxFormulaId {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        Formula.builder().withFormula(id);
    }
}
// next class
public class Sb_FxReturnTypeText {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        Formula.builder().withReturnType('STRING');
    }
}
// next class
public class Sb_FxTemplateText {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        Formula.builder().parseAsTemplate('true');
    }
}
// next class
public class Sb_FxTemplateNull {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        Formula.builder().parseAsTemplate(null);
    }
}
// next class
public class Sb_FxGlobalsStrings {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        Formula.builder().withGlobalVariables(new List<String>());
    }
}
// next class
public class Sb_FxTypeInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        Formula.builder().withType(5);
    }
}
// next class
public class Sb_FxTypeClass {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        Formula.builder().withType(Account.class);
    }
}
// next class
public class Sb_FxEvaluateInteger {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        Formula.builder().build().evaluate(5);
    }
}
// next class
public class Sb_FxRequestEndpoint {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new HttpRequest().setEndpoint(5);
    }
}
// next class
public class Sb_FxRequestTimeoutLong {
    static void run() {
        Integer i = 1; Long l = 1L; Decimal dec = 1.0; Double dbl = 1; String s = 'a'; Id id = UserInfo.getUserId(); Object o = 1; SObject so = new Account(); Account a = new Account(); Contact c = new Contact(); Date d = Date.today(); Datetime dt = Datetime.now();
        new HttpRequest().setTimeout(l);
    }
}
