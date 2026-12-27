// Every argument shape an SObject, HttpRequest or FormulaBuilder method refuses.
public class Sb_AwRec001 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.get(o);
    }
}
// next class
public class Sb_AwRec002 {
    static void run() {
        Integer i = 1; Account a = new Account();
        a.get(i);
    }
}
// next class
public class Sb_AwRec003 {
    static void run() {
        Id id = UserInfo.getUserId(); Account a = new Account();
        a.get(id);
    }
}
// next class
public class Sb_AwRec004 {
    static void run() {
        Account a = new Account();
        a.get(null);
    }
}
// next class
public class Sb_AwRec005 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.isSet(o);
    }
}
// next class
public class Sb_AwRec006 {
    static void run() {
        Integer i = 1; Account a = new Account();
        a.isSet(i);
    }
}
// next class
public class Sb_AwRec007 {
    static void run() {
        Id id = UserInfo.getUserId(); Account a = new Account();
        a.isSet(id);
    }
}
// next class
public class Sb_AwRec008 {
    static void run() {
        Account a = new Account();
        a.isSet(null);
    }
}
// next class
public class Sb_AwRec009 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.put(o, 1);
    }
}
// next class
public class Sb_AwRec010 {
    static void run() {
        Integer i = 1; Account a = new Account();
        a.put(i, 1);
    }
}
// next class
public class Sb_AwRec011 {
    static void run() {
        Id id = UserInfo.getUserId(); Account a = new Account();
        a.put(id, 1);
    }
}
// next class
public class Sb_AwRec012 {
    static void run() {
        Account a = new Account();
        a.put(null, 1);
    }
}
// next class
public class Sb_AwRec013 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.getSObject(o);
    }
}
// next class
public class Sb_AwRec014 {
    static void run() {
        Integer i = 1; Account a = new Account();
        a.getSObject(i);
    }
}
// next class
public class Sb_AwRec015 {
    static void run() {
        Id id = UserInfo.getUserId(); Account a = new Account();
        a.getSObject(id);
    }
}
// next class
public class Sb_AwRec016 {
    static void run() {
        Account a = new Account();
        a.getSObject(null);
    }
}
// next class
public class Sb_AwRec017 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.getSObjects(o);
    }
}
// next class
public class Sb_AwRec018 {
    static void run() {
        Integer i = 1; Account a = new Account();
        a.getSObjects(i);
    }
}
// next class
public class Sb_AwRec019 {
    static void run() {
        Id id = UserInfo.getUserId(); Account a = new Account();
        a.getSObjects(id);
    }
}
// next class
public class Sb_AwRec020 {
    static void run() {
        Account a = new Account();
        a.getSObjects(Account.Name);
    }
}
// next class
public class Sb_AwRec021 {
    static void run() {
        Account a = new Account();
        a.getSObjects(null);
    }
}
// next class
public class Sb_AwRec022 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.putSObject(o, a);
    }
}
// next class
public class Sb_AwRec023 {
    static void run() {
        Integer i = 1; Account a = new Account();
        a.putSObject(i, a);
    }
}
// next class
public class Sb_AwRec024 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.putSObject('a', o);
    }
}
// next class
public class Sb_AwRec025 {
    static void run() {
        String s = 'a'; Account a = new Account();
        a.putSObject('a', s);
    }
}
// next class
public class Sb_AwRec026 {
    static void run() {
        Account a = new Account();
        a.putSObject(null, null);
    }
}
// next class
public class Sb_AwRec027 {
    static void run() {
        Account a = new Account(); Contact c = new Contact();
        a.putSObject(c.AccountId, a);
    }
}
// next class
public class Sb_AwRec028 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.clone(o);
    }
}
// next class
public class Sb_AwRec029 {
    static void run() {
        String s = 'a'; Account a = new Account();
        a.clone(s);
    }
}
// next class
public class Sb_AwRec030 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.clone(o, true);
    }
}
// next class
public class Sb_AwRec031 {
    static void run() {
        String s = 'a'; Account a = new Account();
        a.clone(s, true);
    }
}
// next class
public class Sb_AwRec032 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.clone(true, o);
    }
}
// next class
public class Sb_AwRec033 {
    static void run() {
        String s = 'a'; Account a = new Account();
        a.clone(true, s);
    }
}
// next class
public class Sb_AwRec034 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.clone(o, true, true);
    }
}
// next class
public class Sb_AwRec035 {
    static void run() {
        String s = 'a'; Account a = new Account();
        a.clone(s, true, true);
    }
}
// next class
public class Sb_AwRec036 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.clone(true, o, true);
    }
}
// next class
public class Sb_AwRec037 {
    static void run() {
        String s = 'a'; Account a = new Account();
        a.clone(true, s, true);
    }
}
// next class
public class Sb_AwRec038 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.clone(true, true, o);
    }
}
// next class
public class Sb_AwRec039 {
    static void run() {
        String s = 'a'; Account a = new Account();
        a.clone(true, true, s);
    }
}
// next class
public class Sb_AwRec040 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.clone(o, true, true, true);
    }
}
// next class
public class Sb_AwRec041 {
    static void run() {
        String s = 'a'; Account a = new Account();
        a.clone(s, true, true, true);
    }
}
// next class
public class Sb_AwRec042 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.clone(true, o, true, true);
    }
}
// next class
public class Sb_AwRec043 {
    static void run() {
        String s = 'a'; Account a = new Account();
        a.clone(true, s, true, true);
    }
}
// next class
public class Sb_AwRec044 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.clone(true, true, o, true);
    }
}
// next class
public class Sb_AwRec045 {
    static void run() {
        String s = 'a'; Account a = new Account();
        a.clone(true, true, s, true);
    }
}
// next class
public class Sb_AwRec046 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.clone(true, true, true, o);
    }
}
// next class
public class Sb_AwRec047 {
    static void run() {
        String s = 'a'; Account a = new Account();
        a.clone(true, true, true, s);
    }
}
// next class
public class Sb_AwRec048 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.setOptions(o);
    }
}
// next class
public class Sb_AwRec049 {
    static void run() {
        String s = 'a'; Account a = new Account();
        a.setOptions(s);
    }
}
// next class
public class Sb_AwRec050 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.addError(o);
    }
}
// next class
public class Sb_AwRec051 {
    static void run() {
        Integer i = 1; Account a = new Account();
        a.addError(i);
    }
}
// next class
public class Sb_AwRec052 {
    static void run() {
        Id id = UserInfo.getUserId(); Account a = new Account();
        a.addError(id);
    }
}
// next class
public class Sb_AwRec053 {
    static void run() {
        Account a = new Account();
        a.addError(null);
    }
}
// next class
public class Sb_AwRec054 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.addError(o, 'a');
    }
}
// next class
public class Sb_AwRec055 {
    static void run() {
        Integer i = 1; Account a = new Account();
        a.addError(i, 'a');
    }
}
// next class
public class Sb_AwRec056 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.addError('a', o);
    }
}
// next class
public class Sb_AwRec057 {
    static void run() {
        Integer i = 1; Account a = new Account();
        a.addError('a', i);
    }
}
// next class
public class Sb_AwRec058 {
    static void run() {
        String s = 'a'; Account a = new Account();
        a.addError(Account.Name, s);
    }
}
// next class
public class Sb_AwRec059 {
    static void run() {
        Account a = new Account();
        a.addError(null, null);
    }
}
// next class
public class Sb_AwRec060 {
    static void run() {
        String s = 'a'; Account a = new Account();
        a.addError(s, true);
    }
}
// next class
public class Sb_AwRec061 {
    static void run() {
        Account a = new Account();
        a.addError(new NullPointerException(), true);
    }
}
// next class
public class Sb_AwRec062 {
    static void run() {
        Object o = 1; Account a = new Account();
        a.addError(o, true);
    }
}
// next class
public class Sb_AwRec063 {
    static void run() {
        Account a = new Account();
        a.addError(null, true);
    }
}
// next class
public class Sb_AwRec064 {
    static void run() {
        Integer i = 1; Account a = new Account();
        a.addError(Account.Name, i);
    }
}
// next class
public class Sb_AwHttp001 {
    static void run() {
        Object o = 1;
        new HttpRequest().setEndpoint(o);
    }
}
// next class
public class Sb_AwHttp002 {
    static void run() {
        Integer i = 1;
        new HttpRequest().setEndpoint(i);
    }
}
// next class
public class Sb_AwHttp003 {
    static void run() {
        Id id = UserInfo.getUserId();
        new HttpRequest().setEndpoint(id);
    }
}
// next class
public class Sb_AwHttp004 {
    static void run() {
        Object o = 1;
        new HttpRequest().setMethod(o);
    }
}
// next class
public class Sb_AwHttp005 {
    static void run() {
        Integer i = 1;
        new HttpRequest().setMethod(i);
    }
}
// next class
public class Sb_AwHttp006 {
    static void run() {
        Object o = 1;
        new HttpRequest().setBody(o);
    }
}
// next class
public class Sb_AwHttp007 {
    static void run() {
        Integer i = 1;
        new HttpRequest().setBody(i);
    }
}
// next class
public class Sb_AwHttp008 {
    static void run() {
        Object o = 1;
        new HttpRequest().getHeader(o);
    }
}
// next class
public class Sb_AwHttp009 {
    static void run() {
        Integer i = 1;
        new HttpRequest().getHeader(i);
    }
}
// next class
public class Sb_AwHttp010 {
    static void run() {
        Object o = 1;
        new HttpRequest().setBodyAsBlob(o);
    }
}
// next class
public class Sb_AwHttp011 {
    static void run() {
        String s = 'a';
        new HttpRequest().setBodyAsBlob(s);
    }
}
// next class
public class Sb_AwHttp012 {
    static void run() {
        Object o = 1; String s = 'a';
        new HttpRequest().setHeader(o, s);
    }
}
// next class
public class Sb_AwHttp013 {
    static void run() {
        Integer i = 1; String s = 'a';
        new HttpRequest().setHeader(i, s);
    }
}
// next class
public class Sb_AwHttp014 {
    static void run() {
        Object o = 1; String s = 'a';
        new HttpRequest().setHeader(s, o);
    }
}
// next class
public class Sb_AwHttp015 {
    static void run() {
        Integer i = 1; String s = 'a';
        new HttpRequest().setHeader(s, i);
    }
}
// next class
public class Sb_AwHttp016 {
    static void run() {
        Object o = 1;
        new HttpRequest().setCompressed(o);
    }
}
// next class
public class Sb_AwHttp017 {
    static void run() {
        String s = 'a';
        new HttpRequest().setCompressed(s);
    }
}
// next class
public class Sb_AwHttp018 {
    static void run() {
        Object o = 1;
        new HttpRequest().setTimeout(o);
    }
}
// next class
public class Sb_AwHttp019 {
    static void run() {
        Long l = 1L;
        new HttpRequest().setTimeout(l);
    }
}
// next class
public class Sb_AwHttp020 {
    static void run() {
        Decimal dec = 1.0;
        new HttpRequest().setTimeout(dec);
    }
}
// next class
public class Sb_AwHttp021 {
    static void run() {
        String s = 'a';
        new HttpRequest().setTimeout(s);
    }
}
// next class
public class Sb_AwHttp022 {
    static void run() {
        Object o = 1;
        Formula.builder().withFormula(o);
    }
}
// next class
public class Sb_AwHttp023 {
    static void run() {
        Integer i = 1;
        Formula.builder().withFormula(i);
    }
}
// next class
public class Sb_AwHttp024 {
    static void run() {
        Object o = 1;
        Formula.builder().withReturnType(o);
    }
}
// next class
public class Sb_AwHttp025 {
    static void run() {
        String s = 'a';
        Formula.builder().withReturnType(s);
    }
}
// next class
public class Sb_AwHttp026 {
    static void run() {
        Object o = 1;
        Formula.builder().parseAsTemplate(o);
    }
}
// next class
public class Sb_AwHttp027 {
    static void run() {
        String s = 'a';
        Formula.builder().parseAsTemplate(s);
    }
}
// next class
public class Sb_AwHttp028 {
    static void run() {
        Object o = 1;
        Formula.builder().withGlobalVariables(o);
    }
}
// next class
public class Sb_AwHttp029 {
    static void run() {
        String s = 'a';
        Formula.builder().withGlobalVariables(s);
    }
}
// next class
public class Sb_AwHttp030 {
    static void run() {
        Object o = 1;
        Formula.builder().withType(o);
    }
}
// next class
public class Sb_AwHttp031 {
    static void run() {
        String s = 'a';
        Formula.builder().withType(s);
    }
}
// next class
public class Sb_AwHttp032 {
    static void run() {
        Integer i = 1;
        Formula.builder().withType(i);
    }
}
