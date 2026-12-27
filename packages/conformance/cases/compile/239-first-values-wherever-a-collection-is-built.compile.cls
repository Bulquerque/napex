// A wrong first value in each place a collection is built, and the forms an org takes.
public class Sb_Fp_000 {
    public List<String> f = new List<String>{
        1
    };
}
// next class
public class Sb_Fp_001 {
    public static final Set<String> F = new Set<String>{ 1 };
}
// next class
public class Sb_Fp_002 {
    public static Map<String, Integer> F;
    static {
        F = new Map<String, Integer>{ 'a' => 'b' };
    }
}
// next class
public class Sb_Fp_003 {
    public List<String> P {
        get {
            return new List<String>{ 1 };
        }
    }
}
// next class
public class Sb_Fp_004 {
    public List<Integer> run() {
        return new List<String>{ 1 };
    }
}
// next class
public class Sb_Fp_005 {
    public void take(List<Integer> v) {}
    public void run() {
        take(new List<String>{ 1 });
    }
}
// next class
public class Sb_Fp_006 {
    public void run() {
        for (String s : new List<String>{ 1 }) {}
    }
}
// next class
public class Sb_Fp_007 {
    public void run() {
        Integer n = new Set<String>{ 1 }.size();
    }
}
// next class
public class Sb_Fp_008 {
    public class Nest {
        List<String> f = new List<String>{ 1 };
    }
}
// next class
public class Sb_Fp_009 {
    public void run() {
        System.debug(new Map<String, Integer>{ 'a' => 'b' });
    }
}
// next class
trigger Sb_Fp_010 on Account (before insert) {
    List<String> x = new List<String>{ 1 };
}
// next class
public class Sb_Fp_011 {
    public void run() {
        Object x = new list<string>{ 1 };
    }
}
// next class
public class Sb_Fp_012 {
    public void run() {
        Object x = new List<Schema.Account>{ new Contact() };
    }
}
// next class
public class Sb_Fp_013 {
    public void run() {
        Object x = new List<sobject>{ 'a' };
    }
}
// next class
public class Sb_Fp_014 {
    public void run() {
        Object x = new Map<id, account>{ 'a' => new contact() };
    }
}
// next class
public class Sb_Fp_015 {
    public void run() {
        Object x = new List<String>{ 'a', null, UserInfo.getUserId() };
        x = new Set<Id>{ '001000000000001', null };
        x = new List<Decimal>{ 1, 2L, 3.5d, 4.5, null };
        x = new Set<Object>{ 1, 'a', null };
        x = new Map<Id, SObject>{ '001000000000001' => new Account(), null => null };
        x = new List<String>{};
        x = new Set<String>{};
        x = new Map<String, String>{};
        x = new String[]{ 'a' };
        x = new List<Datetime>{ Date.today() };
        x = new List<List<Object>>{ new List<Object>{ 1 } };
    }
}
