// A query, a call or an expression between the braces.
public class Sb_Fq_000 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ [SELECT Id FROM Account LIMIT 1] };
    }
}
// next class
public class Sb_Fq_001 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ [SELECT Id FROM Contact LIMIT 1] };
    }
}
// next class
public class Sb_Fq_002 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ [SELECT COUNT() FROM Account] };
    }
}
// next class
public class Sb_Fq_003 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ [SELECT COUNT(Id) c FROM Account] };
    }
}
// next class
public class Sb_Fq_004 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ [SELECT Name FROM Account GROUP BY Name] };
    }
}
// next class
public class Sb_Fq_005 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ num() };
    }
}
// next class
public class Sb_Fq_006 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ str() };
    }
}
// next class
public class Sb_Fq_007 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ box() };
    }
}
// next class
public class Sb_Fq_008 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ nothing() };
    }
}
// next class
public class Sb_Fq_009 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ n };
    }
}
// next class
public class Sb_Fq_010 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ this.field };
    }
}
// next class
public class Sb_Fq_011 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ field };
    }
}
// next class
public class Sb_Fq_012 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ this.num() };
    }
}
// next class
public class Sb_Fq_013 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ UserInfo.getName() };
    }
}
// next class
public class Sb_Fq_014 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ UserInfo.getUserId() };
    }
}
// next class
public class Sb_Fq_015 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ Integer.valueOf('1') };
    }
}
// next class
public class Sb_Fq_016 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ Date.today() };
    }
}
// next class
public class Sb_Fq_017 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ System.now() };
    }
}
// next class
public class Sb_Fq_018 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ System.debug(1) };
    }
}
// next class
public class Sb_Fq_019 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ new Map<String, Object>().get('a') };
    }
}
// next class
public class Sb_Fq_020 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ new List<Object>().get(0) };
    }
}
// next class
public class Sb_Fq_021 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ new List<Object>()[0] };
    }
}
// next class
public class Sb_Fq_022 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ new List<Integer>().get(0) };
    }
}
// next class
public class Sb_Fq_023 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ new List<Integer>()[0] };
    }
}
// next class
public class Sb_Fq_024 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ new Set<Integer>().add(1) };
    }
}
// next class
public class Sb_Fq_025 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ new Account().get('Name') };
    }
}
// next class
public class Sb_Fq_026 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ new Account().Name };
    }
}
// next class
public class Sb_Fq_027 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ new Account().NumberOfEmployees };
    }
}
// next class
public class Sb_Fq_028 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ new Account().Owner };
    }
}
// next class
public class Sb_Fq_029 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ Database.query('SELECT Id FROM Account') };
    }
}
// next class
public class Sb_Fq_030 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ (Object) 1 };
    }
}
// next class
public class Sb_Fq_031 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ (String) null };
    }
}
// next class
public class Sb_Fq_032 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ true ? 1 : 2 };
    }
}
// next class
public class Sb_Fq_033 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ true ? new Account() : null };
    }
}
// next class
public class Sb_Fq_034 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ true ? null : 1 };
    }
}
// next class
public class Sb_Fq_035 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ 1 + 1 };
    }
}
// next class
public class Sb_Fq_036 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ 'a' + 1 };
    }
}
// next class
public class Sb_Fq_037 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ 1 == 1 };
    }
}
// next class
public class Sb_Fq_038 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ !true };
    }
}
// next class
public class Sb_Fq_039 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ -1 };
    }
}
// next class
public class Sb_Fq_040 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ 1 & 1 };
    }
}
// next class
public class Sb_Fq_041 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ n++ };
    }
}
// next class
public class Sb_Fq_042 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ n = 1 };
    }
}
// next class
public class Sb_Fq_043 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ n += 1 };
    }
}
// next class
public class Sb_Fq_044 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ box() ?? box() };
    }
}
// next class
public class Sb_Fq_045 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ str()?.length() };
    }
}
// next class
public class Sb_Fq_046 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ new Box() };
    }
}
// next class
public class Sb_Fq_047 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ Account.SObjectType };
    }
}
// next class
public class Sb_Fq_048 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ Account.Name };
    }
}
// next class
public class Sb_Fq_049 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ Account.class };
    }
}
// next class
public class Sb_Fq_050 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<String>{ String.class };
    }
}
// next class
public class Sb_Fq_051 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ [SELECT Id FROM Account LIMIT 1] };
    }
}
// next class
public class Sb_Fq_052 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ [SELECT Id FROM Contact LIMIT 1] };
    }
}
// next class
public class Sb_Fq_053 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ [SELECT COUNT() FROM Account] };
    }
}
// next class
public class Sb_Fq_054 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ [SELECT COUNT(Id) c FROM Account] };
    }
}
// next class
public class Sb_Fq_055 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ [SELECT Name FROM Account GROUP BY Name] };
    }
}
// next class
public class Sb_Fq_056 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ num() };
    }
}
// next class
public class Sb_Fq_057 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ str() };
    }
}
// next class
public class Sb_Fq_058 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ box() };
    }
}
// next class
public class Sb_Fq_059 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ nothing() };
    }
}
// next class
public class Sb_Fq_060 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ n };
    }
}
// next class
public class Sb_Fq_061 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ this.field };
    }
}
// next class
public class Sb_Fq_062 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ field };
    }
}
// next class
public class Sb_Fq_063 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ this.num() };
    }
}
// next class
public class Sb_Fq_064 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ UserInfo.getName() };
    }
}
// next class
public class Sb_Fq_065 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ UserInfo.getUserId() };
    }
}
// next class
public class Sb_Fq_066 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ Integer.valueOf('1') };
    }
}
// next class
public class Sb_Fq_067 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ Date.today() };
    }
}
// next class
public class Sb_Fq_068 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ System.now() };
    }
}
// next class
public class Sb_Fq_069 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ System.debug(1) };
    }
}
// next class
public class Sb_Fq_070 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ new Map<String, Object>().get('a') };
    }
}
// next class
public class Sb_Fq_071 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ new List<Object>().get(0) };
    }
}
// next class
public class Sb_Fq_072 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ new List<Object>()[0] };
    }
}
// next class
public class Sb_Fq_073 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ new List<Integer>().get(0) };
    }
}
// next class
public class Sb_Fq_074 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ new List<Integer>()[0] };
    }
}
// next class
public class Sb_Fq_075 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ new Set<Integer>().add(1) };
    }
}
// next class
public class Sb_Fq_076 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ new Account().get('Name') };
    }
}
// next class
public class Sb_Fq_077 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ new Account().Name };
    }
}
// next class
public class Sb_Fq_078 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ new Account().NumberOfEmployees };
    }
}
// next class
public class Sb_Fq_079 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ new Account().Owner };
    }
}
// next class
public class Sb_Fq_080 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ Database.query('SELECT Id FROM Account') };
    }
}
// next class
public class Sb_Fq_081 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ (Object) 1 };
    }
}
// next class
public class Sb_Fq_082 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ (String) null };
    }
}
// next class
public class Sb_Fq_083 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ true ? 1 : 2 };
    }
}
// next class
public class Sb_Fq_084 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ true ? new Account() : null };
    }
}
// next class
public class Sb_Fq_085 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ true ? null : 1 };
    }
}
// next class
public class Sb_Fq_086 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ 1 + 1 };
    }
}
// next class
public class Sb_Fq_087 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ 'a' + 1 };
    }
}
// next class
public class Sb_Fq_088 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ 1 == 1 };
    }
}
// next class
public class Sb_Fq_089 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ !true };
    }
}
// next class
public class Sb_Fq_090 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ -1 };
    }
}
// next class
public class Sb_Fq_091 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ 1 & 1 };
    }
}
// next class
public class Sb_Fq_092 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ n++ };
    }
}
// next class
public class Sb_Fq_093 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ n = 1 };
    }
}
// next class
public class Sb_Fq_094 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ n += 1 };
    }
}
// next class
public class Sb_Fq_095 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ box() ?? box() };
    }
}
// next class
public class Sb_Fq_096 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ str()?.length() };
    }
}
// next class
public class Sb_Fq_097 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ new Box() };
    }
}
// next class
public class Sb_Fq_098 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ Account.SObjectType };
    }
}
// next class
public class Sb_Fq_099 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ Account.Name };
    }
}
// next class
public class Sb_Fq_100 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ Account.class };
    }
}
// next class
public class Sb_Fq_101 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Integer>{ String.class };
    }
}
// next class
public class Sb_Fq_102 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ [SELECT Id FROM Account LIMIT 1] };
    }
}
// next class
public class Sb_Fq_103 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ [SELECT Id FROM Contact LIMIT 1] };
    }
}
// next class
public class Sb_Fq_104 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ [SELECT COUNT() FROM Account] };
    }
}
// next class
public class Sb_Fq_105 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ [SELECT COUNT(Id) c FROM Account] };
    }
}
// next class
public class Sb_Fq_106 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ [SELECT Name FROM Account GROUP BY Name] };
    }
}
// next class
public class Sb_Fq_107 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ num() };
    }
}
// next class
public class Sb_Fq_108 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ str() };
    }
}
// next class
public class Sb_Fq_109 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ box() };
    }
}
// next class
public class Sb_Fq_110 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ nothing() };
    }
}
// next class
public class Sb_Fq_111 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ n };
    }
}
// next class
public class Sb_Fq_112 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ this.field };
    }
}
// next class
public class Sb_Fq_113 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ field };
    }
}
// next class
public class Sb_Fq_114 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ this.num() };
    }
}
// next class
public class Sb_Fq_115 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ UserInfo.getName() };
    }
}
// next class
public class Sb_Fq_116 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ UserInfo.getUserId() };
    }
}
// next class
public class Sb_Fq_117 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ Integer.valueOf('1') };
    }
}
// next class
public class Sb_Fq_118 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ Date.today() };
    }
}
// next class
public class Sb_Fq_119 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ System.now() };
    }
}
// next class
public class Sb_Fq_120 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ System.debug(1) };
    }
}
// next class
public class Sb_Fq_121 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ new Map<String, Object>().get('a') };
    }
}
// next class
public class Sb_Fq_122 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ new List<Object>().get(0) };
    }
}
// next class
public class Sb_Fq_123 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ new List<Object>()[0] };
    }
}
// next class
public class Sb_Fq_124 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ new List<Integer>().get(0) };
    }
}
// next class
public class Sb_Fq_125 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ new List<Integer>()[0] };
    }
}
// next class
public class Sb_Fq_126 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ new Set<Integer>().add(1) };
    }
}
// next class
public class Sb_Fq_127 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ new Account().get('Name') };
    }
}
// next class
public class Sb_Fq_128 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ new Account().Name };
    }
}
// next class
public class Sb_Fq_129 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ new Account().NumberOfEmployees };
    }
}
// next class
public class Sb_Fq_130 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ new Account().Owner };
    }
}
// next class
public class Sb_Fq_131 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ new Account().clone() };
    }
}
// next class
public class Sb_Fq_132 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ Database.query('SELECT Id FROM Account') };
    }
}
// next class
public class Sb_Fq_133 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ (Object) 1 };
    }
}
// next class
public class Sb_Fq_134 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ (String) null };
    }
}
// next class
public class Sb_Fq_135 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ true ? 1 : 2 };
    }
}
// next class
public class Sb_Fq_136 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ true ? new Account() : null };
    }
}
// next class
public class Sb_Fq_137 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ true ? null : 1 };
    }
}
// next class
public class Sb_Fq_138 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ 1 + 1 };
    }
}
// next class
public class Sb_Fq_139 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ 'a' + 1 };
    }
}
// next class
public class Sb_Fq_140 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ 1 == 1 };
    }
}
// next class
public class Sb_Fq_141 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ !true };
    }
}
// next class
public class Sb_Fq_142 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ -1 };
    }
}
// next class
public class Sb_Fq_143 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ 1 & 1 };
    }
}
// next class
public class Sb_Fq_144 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ n++ };
    }
}
// next class
public class Sb_Fq_145 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ n = 1 };
    }
}
// next class
public class Sb_Fq_146 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ n += 1 };
    }
}
// next class
public class Sb_Fq_147 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ box() ?? box() };
    }
}
// next class
public class Sb_Fq_148 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ str()?.length() };
    }
}
// next class
public class Sb_Fq_149 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ new Box() };
    }
}
// next class
public class Sb_Fq_150 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ Account.SObjectType };
    }
}
// next class
public class Sb_Fq_151 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ Account.Name };
    }
}
// next class
public class Sb_Fq_152 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ Account.class };
    }
}
// next class
public class Sb_Fq_153 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Account>{ String.class };
    }
}
// next class
public class Sb_Fq_154 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ [SELECT Id FROM Account LIMIT 1] };
    }
}
// next class
public class Sb_Fq_155 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ [SELECT Id FROM Contact LIMIT 1] };
    }
}
// next class
public class Sb_Fq_156 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ [SELECT COUNT() FROM Account] };
    }
}
// next class
public class Sb_Fq_157 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ [SELECT COUNT(Id) c FROM Account] };
    }
}
// next class
public class Sb_Fq_158 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ [SELECT Name FROM Account GROUP BY Name] };
    }
}
// next class
public class Sb_Fq_159 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ num() };
    }
}
// next class
public class Sb_Fq_160 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ str() };
    }
}
// next class
public class Sb_Fq_161 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ box() };
    }
}
// next class
public class Sb_Fq_162 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ nothing() };
    }
}
// next class
public class Sb_Fq_163 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ n };
    }
}
// next class
public class Sb_Fq_164 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ this.field };
    }
}
// next class
public class Sb_Fq_165 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ field };
    }
}
// next class
public class Sb_Fq_166 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ this.num() };
    }
}
// next class
public class Sb_Fq_167 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ JSON.deserializeUntyped('1') };
    }
}
// next class
public class Sb_Fq_168 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ UserInfo.getName() };
    }
}
// next class
public class Sb_Fq_169 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ UserInfo.getUserId() };
    }
}
// next class
public class Sb_Fq_170 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ Integer.valueOf('1') };
    }
}
// next class
public class Sb_Fq_171 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ Date.today() };
    }
}
// next class
public class Sb_Fq_172 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ System.now() };
    }
}
// next class
public class Sb_Fq_173 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ System.debug(1) };
    }
}
// next class
public class Sb_Fq_174 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ new Map<String, Object>().get('a') };
    }
}
// next class
public class Sb_Fq_175 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ new List<Object>().get(0) };
    }
}
// next class
public class Sb_Fq_176 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ new List<Object>()[0] };
    }
}
// next class
public class Sb_Fq_177 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ new List<Integer>().get(0) };
    }
}
// next class
public class Sb_Fq_178 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ new List<Integer>()[0] };
    }
}
// next class
public class Sb_Fq_179 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ new List<Object>{ 1 }.iterator().next() };
    }
}
// next class
public class Sb_Fq_180 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ new List<Integer>().add(1) };
    }
}
// next class
public class Sb_Fq_181 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ new Set<Integer>().add(1) };
    }
}
// next class
public class Sb_Fq_182 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ new Account().get('Name') };
    }
}
// next class
public class Sb_Fq_183 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ new Account().Name };
    }
}
// next class
public class Sb_Fq_184 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ new Account().NumberOfEmployees };
    }
}
// next class
public class Sb_Fq_185 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ new Account().Owner };
    }
}
// next class
public class Sb_Fq_186 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ new Account().clone() };
    }
}
// next class
public class Sb_Fq_187 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ Database.query('SELECT Id FROM Account') };
    }
}
// next class
public class Sb_Fq_188 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ Type.forName('String').newInstance() };
    }
}
// next class
public class Sb_Fq_189 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ (Object) 1 };
    }
}
// next class
public class Sb_Fq_190 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ (String) null };
    }
}
// next class
public class Sb_Fq_191 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ true ? 1 : 2 };
    }
}
// next class
public class Sb_Fq_192 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ true ? new Account() : null };
    }
}
// next class
public class Sb_Fq_193 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ true ? null : 1 };
    }
}
// next class
public class Sb_Fq_194 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ 1 + 1 };
    }
}
// next class
public class Sb_Fq_195 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ 'a' + 1 };
    }
}
// next class
public class Sb_Fq_196 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ 1 == 1 };
    }
}
// next class
public class Sb_Fq_197 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ !true };
    }
}
// next class
public class Sb_Fq_198 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ -1 };
    }
}
// next class
public class Sb_Fq_199 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ 1 & 1 };
    }
}
// next class
public class Sb_Fq_200 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ n++ };
    }
}
// next class
public class Sb_Fq_201 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ n = 1 };
    }
}
// next class
public class Sb_Fq_202 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ n += 1 };
    }
}
// next class
public class Sb_Fq_203 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ box() ?? box() };
    }
}
// next class
public class Sb_Fq_204 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ str()?.length() };
    }
}
// next class
public class Sb_Fq_205 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ new Box() };
    }
}
// next class
public class Sb_Fq_206 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ Schema.SObjectType.Account };
    }
}
// next class
public class Sb_Fq_207 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ Account.SObjectType };
    }
}
// next class
public class Sb_Fq_208 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ Account.Name };
    }
}
// next class
public class Sb_Fq_209 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ Account.class };
    }
}
// next class
public class Sb_Fq_210 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ String.class };
    }
}
// next class
public class Sb_Fq_211 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ Trigger.new };
    }
}
// next class
public class Sb_Fq_212 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<Object>{ Trigger.oldMap };
    }
}
// next class
public class Sb_Fq_213 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<String>{ [SELECT Id FROM Account LIMIT 1] };
    }
}
// next class
public class Sb_Fq_214 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<String>{ [SELECT Id FROM Contact LIMIT 1] };
    }
}
// next class
public class Sb_Fq_215 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<String>{ [SELECT COUNT() FROM Account] };
    }
}
// next class
public class Sb_Fq_216 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<String>{ [SELECT COUNT(Id) c FROM Account] };
    }
}
// next class
public class Sb_Fq_217 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<String>{ [SELECT Name FROM Account GROUP BY Name] };
    }
}
// next class
public class Sb_Fq_218 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<Account>{ [SELECT Id FROM Account LIMIT 1] };
    }
}
// next class
public class Sb_Fq_219 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<Account>{ [SELECT Id FROM Contact LIMIT 1] };
    }
}
// next class
public class Sb_Fq_220 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<Account>{ [SELECT COUNT() FROM Account] };
    }
}
// next class
public class Sb_Fq_221 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<Account>{ [SELECT COUNT(Id) c FROM Account] };
    }
}
// next class
public class Sb_Fq_222 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<Account>{ [SELECT Name FROM Account GROUP BY Name] };
    }
}
// next class
public class Sb_Fq_223 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<Integer>{ [SELECT Id FROM Account LIMIT 1] };
    }
}
// next class
public class Sb_Fq_224 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<Integer>{ [SELECT Id FROM Contact LIMIT 1] };
    }
}
// next class
public class Sb_Fq_225 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<Integer>{ [SELECT COUNT() FROM Account] };
    }
}
// next class
public class Sb_Fq_226 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<Integer>{ [SELECT COUNT(Id) c FROM Account] };
    }
}
// next class
public class Sb_Fq_227 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<Integer>{ [SELECT Name FROM Account GROUP BY Name] };
    }
}
// next class
public class Sb_Fq_228 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<SObject>{ [SELECT Id FROM Account LIMIT 1] };
    }
}
// next class
public class Sb_Fq_229 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<SObject>{ [SELECT Id FROM Contact LIMIT 1] };
    }
}
// next class
public class Sb_Fq_230 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<SObject>{ [SELECT COUNT() FROM Account] };
    }
}
// next class
public class Sb_Fq_231 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<SObject>{ [SELECT COUNT(Id) c FROM Account] };
    }
}
// next class
public class Sb_Fq_232 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<SObject>{ [SELECT Name FROM Account GROUP BY Name] };
    }
}
// next class
public class Sb_Fq_233 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<Account>>{ [SELECT Id FROM Account LIMIT 1] };
    }
}
// next class
public class Sb_Fq_234 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<Account>>{ [SELECT Id FROM Contact LIMIT 1] };
    }
}
// next class
public class Sb_Fq_235 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<Account>>{ [SELECT COUNT() FROM Account] };
    }
}
// next class
public class Sb_Fq_236 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<Account>>{ [SELECT COUNT(Id) c FROM Account] };
    }
}
// next class
public class Sb_Fq_237 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<Account>>{ [SELECT Name FROM Account GROUP BY Name] };
    }
}
// next class
public class Sb_Fq_238 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<Contact>>{ [SELECT Id FROM Account LIMIT 1] };
    }
}
// next class
public class Sb_Fq_239 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<Contact>>{ [SELECT Id FROM Contact LIMIT 1] };
    }
}
// next class
public class Sb_Fq_240 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<Contact>>{ [SELECT COUNT() FROM Account] };
    }
}
// next class
public class Sb_Fq_241 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<Contact>>{ [SELECT COUNT(Id) c FROM Account] };
    }
}
// next class
public class Sb_Fq_242 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<Contact>>{ [SELECT Name FROM Account GROUP BY Name] };
    }
}
// next class
public class Sb_Fq_243 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<String>>{ [SELECT Id FROM Account LIMIT 1] };
    }
}
// next class
public class Sb_Fq_244 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<String>>{ [SELECT Id FROM Contact LIMIT 1] };
    }
}
// next class
public class Sb_Fq_245 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<String>>{ [SELECT COUNT() FROM Account] };
    }
}
// next class
public class Sb_Fq_246 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<String>>{ [SELECT COUNT(Id) c FROM Account] };
    }
}
// next class
public class Sb_Fq_247 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<String>>{ [SELECT Name FROM Account GROUP BY Name] };
    }
}
// next class
public class Sb_Fq_248 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<SObject>>{ [SELECT Id FROM Account LIMIT 1] };
    }
}
// next class
public class Sb_Fq_249 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<SObject>>{ [SELECT Id FROM Contact LIMIT 1] };
    }
}
// next class
public class Sb_Fq_250 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<SObject>>{ [SELECT COUNT() FROM Account] };
    }
}
// next class
public class Sb_Fq_251 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<SObject>>{ [SELECT COUNT(Id) c FROM Account] };
    }
}
// next class
public class Sb_Fq_252 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<List<SObject>>{ [SELECT Name FROM Account GROUP BY Name] };
    }
}
// next class
public class Sb_Fq_253 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<AggregateResult>{ [SELECT Id FROM Account LIMIT 1] };
    }
}
// next class
public class Sb_Fq_254 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<AggregateResult>{ [SELECT Id FROM Contact LIMIT 1] };
    }
}
// next class
public class Sb_Fq_255 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<AggregateResult>{ [SELECT COUNT() FROM Account] };
    }
}
// next class
public class Sb_Fq_256 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<AggregateResult>{ [SELECT COUNT(Id) c FROM Account] };
    }
}
// next class
public class Sb_Fq_257 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new List<AggregateResult>{ [SELECT Name FROM Account GROUP BY Name] };
    }
}
// next class
public class Sb_Fq_258 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<List<Account>>{ [SELECT Id FROM Account LIMIT 1] };
    }
}
// next class
public class Sb_Fq_259 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<List<Account>>{ [SELECT Id FROM Contact LIMIT 1] };
    }
}
// next class
public class Sb_Fq_260 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<List<Account>>{ [SELECT COUNT() FROM Account] };
    }
}
// next class
public class Sb_Fq_261 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<List<Account>>{ [SELECT COUNT(Id) c FROM Account] };
    }
}
// next class
public class Sb_Fq_262 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Set<List<Account>>{ [SELECT Name FROM Account GROUP BY Name] };
    }
}
// next class
public class Sb_Fq_263 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Map<String, String>{ 'k' => [SELECT Id FROM Account LIMIT 1] };
    }
}
// next class
public class Sb_Fq_264 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Map<String, String>{ 'k' => [SELECT Id FROM Contact LIMIT 1] };
    }
}
// next class
public class Sb_Fq_265 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Map<String, String>{ 'k' => [SELECT COUNT() FROM Account] };
    }
}
// next class
public class Sb_Fq_266 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Map<String, String>{ 'k' => [SELECT COUNT(Id) c FROM Account] };
    }
}
// next class
public class Sb_Fq_267 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Map<String, String>{ 'k' => [SELECT Name FROM Account GROUP BY Name] };
    }
}
// next class
public class Sb_Fq_268 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Map<Account, String>{ [SELECT Id FROM Account LIMIT 1] => 'a' };
    }
}
// next class
public class Sb_Fq_269 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Map<Account, String>{ [SELECT Id FROM Contact LIMIT 1] => 'a' };
    }
}
// next class
public class Sb_Fq_270 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Map<Account, String>{ [SELECT COUNT() FROM Account] => 'a' };
    }
}
// next class
public class Sb_Fq_271 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Map<Account, String>{ [SELECT COUNT(Id) c FROM Account] => 'a' };
    }
}
// next class
public class Sb_Fq_272 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Map<Account, String>{ [SELECT Name FROM Account GROUP BY Name] => 'a' };
    }
}
// next class
public class Sb_Fq_273 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Account[]{ [SELECT Id FROM Account LIMIT 1] };
    }
}
// next class
public class Sb_Fq_274 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Account[]{ [SELECT Id FROM Contact LIMIT 1] };
    }
}
// next class
public class Sb_Fq_275 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Account[]{ [SELECT COUNT() FROM Account] };
    }
}
// next class
public class Sb_Fq_276 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Account[]{ [SELECT COUNT(Id) c FROM Account] };
    }
}
// next class
public class Sb_Fq_277 {
    public class Box {}
    public Box box() { return new Box(); }
    public Integer num() { return 1; }
    public String str() { return 'a'; }
    public void nothing() {}
    public Account field;
    public static Integer n;
    public void run() {
        Object x = new Account[]{ [SELECT Name FROM Account GROUP BY Name] };
    }
}
// next class
public class Sb_Fq_278 {
    public void run(Object v) {
        Object x = new List<String>{ v };
    }
}
// next class
public class Sb_Fq_279 {
    public void run(Object v) {
        Object x = new Set<String>{ v };
    }
}
// next class
public class Sb_Fq_280 {
    public void run(Object v) {
        Object x = new List<Account>{ v };
    }
}
// next class
public class Sb_Fq_281 {
    public void run(Object v) {
        Object x = new Set<Account>{ v };
    }
}
// next class
public class Sb_Fq_282 {
    public void run(Object v) {
        Object x = new List<List<String>>{ v };
    }
}
// next class
public class Sb_Fq_283 {
    public void run(Object v) {
        Object x = new Set<List<String>>{ v };
    }
}
// next class
public class Sb_Fq_284 {
    public void run(Object v) {
        Object x = new List<Contact>{ v };
    }
}
// next class
public class Sb_Fq_285 {
    public void run(Object v) {
        Object x = new Set<Contact>{ v };
    }
}
// next class
public class Sb_Fq_286 {
    public void run(SObject v) {
        Object x = new List<String>{ v };
    }
}
// next class
public class Sb_Fq_287 {
    public void run(SObject v) {
        Object x = new Set<String>{ v };
    }
}
// next class
public class Sb_Fq_288 {
    public void run(SObject v) {
        Object x = new List<Account>{ v };
    }
}
// next class
public class Sb_Fq_289 {
    public void run(SObject v) {
        Object x = new Set<Account>{ v };
    }
}
// next class
public class Sb_Fq_290 {
    public void run(SObject v) {
        Object x = new List<List<String>>{ v };
    }
}
// next class
public class Sb_Fq_291 {
    public void run(SObject v) {
        Object x = new Set<List<String>>{ v };
    }
}
// next class
public class Sb_Fq_292 {
    public void run(SObject v) {
        Object x = new List<Contact>{ v };
    }
}
// next class
public class Sb_Fq_293 {
    public void run(SObject v) {
        Object x = new Set<Contact>{ v };
    }
}
// next class
public class Sb_Fq_294 {
    public void run(List<SObject> v) {
        Object x = new List<String>{ v };
    }
}
// next class
public class Sb_Fq_295 {
    public void run(List<SObject> v) {
        Object x = new Set<String>{ v };
    }
}
// next class
public class Sb_Fq_296 {
    public void run(List<SObject> v) {
        Object x = new List<Account>{ v };
    }
}
// next class
public class Sb_Fq_297 {
    public void run(List<SObject> v) {
        Object x = new Set<Account>{ v };
    }
}
// next class
public class Sb_Fq_298 {
    public void run(List<SObject> v) {
        Object x = new List<List<String>>{ v };
    }
}
// next class
public class Sb_Fq_299 {
    public void run(List<SObject> v) {
        Object x = new Set<List<String>>{ v };
    }
}
// next class
public class Sb_Fq_300 {
    public void run(List<SObject> v) {
        Object x = new List<Contact>{ v };
    }
}
// next class
public class Sb_Fq_301 {
    public void run(List<SObject> v) {
        Object x = new Set<Contact>{ v };
    }
}
// next class
public class Sb_Fq_302 {
    public void run(List<Object> v) {
        Object x = new List<String>{ v };
    }
}
// next class
public class Sb_Fq_303 {
    public void run(List<Object> v) {
        Object x = new Set<String>{ v };
    }
}
// next class
public class Sb_Fq_304 {
    public void run(List<Object> v) {
        Object x = new List<Account>{ v };
    }
}
// next class
public class Sb_Fq_305 {
    public void run(List<Object> v) {
        Object x = new Set<Account>{ v };
    }
}
// next class
public class Sb_Fq_306 {
    public void run(List<Object> v) {
        Object x = new List<List<String>>{ v };
    }
}
// next class
public class Sb_Fq_307 {
    public void run(List<Object> v) {
        Object x = new Set<List<String>>{ v };
    }
}
// next class
public class Sb_Fq_308 {
    public void run(List<Object> v) {
        Object x = new List<Contact>{ v };
    }
}
// next class
public class Sb_Fq_309 {
    public void run(List<Object> v) {
        Object x = new Set<Contact>{ v };
    }
}
// next class
public class Sb_Fq_310 {
    public void run(Map<String, Object> v) {
        Object x = new List<String>{ v };
    }
}
// next class
public class Sb_Fq_311 {
    public void run(Map<String, Object> v) {
        Object x = new Set<String>{ v };
    }
}
// next class
public class Sb_Fq_312 {
    public void run(Map<String, Object> v) {
        Object x = new List<Account>{ v };
    }
}
// next class
public class Sb_Fq_313 {
    public void run(Map<String, Object> v) {
        Object x = new Set<Account>{ v };
    }
}
// next class
public class Sb_Fq_314 {
    public void run(Map<String, Object> v) {
        Object x = new List<List<String>>{ v };
    }
}
// next class
public class Sb_Fq_315 {
    public void run(Map<String, Object> v) {
        Object x = new Set<List<String>>{ v };
    }
}
// next class
public class Sb_Fq_316 {
    public void run(Map<String, Object> v) {
        Object x = new List<Contact>{ v };
    }
}
// next class
public class Sb_Fq_317 {
    public void run(Map<String, Object> v) {
        Object x = new Set<Contact>{ v };
    }
}
