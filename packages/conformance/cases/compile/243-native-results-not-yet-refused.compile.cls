// A native result the org refuses as a first value, and returned or assigned where a narrower type is declared.
public class Sb_Nr_000 {
    public void run(Contact c) {
        Object o = new List<Account>{ JSON.deserialize('{}', Account.class) };
    }
}
// next class
public class Sb_Nr_001 {
    public void run(Contact c) {
        Account v = JSON.deserialize('{}', Account.class);
    }
}
// next class
public class Sb_Nr_002 {
    public Account run(Contact c) {
        return JSON.deserialize('{}', Account.class);
    }
}
// next class
public class Sb_Nr_003 {
    public void run(Contact c) {
        Object o = new List<String>{ JSON.deserialize('{}', Account.class) };
    }
}
// next class
public class Sb_Nr_004 {
    public void run(Contact c) {
        String v = JSON.deserialize('{}', Account.class);
    }
}
// next class
public class Sb_Nr_005 {
    public String run(Contact c) {
        return JSON.deserialize('{}', Account.class);
    }
}
// next class
public class Sb_Nr_006 {
    public void run(Contact c) {
        Object o = new List<Integer>{ JSON.deserialize('{}', Account.class) };
    }
}
// next class
public class Sb_Nr_007 {
    public void run(Contact c) {
        Integer v = JSON.deserialize('{}', Account.class);
    }
}
// next class
public class Sb_Nr_008 {
    public Integer run(Contact c) {
        return JSON.deserialize('{}', Account.class);
    }
}
// next class
public class Sb_Nr_009 {
    public void run(Contact c) {
        Object o = new List<Account>{ JSON.deserializeUntyped('{}') };
    }
}
// next class
public class Sb_Nr_010 {
    public void run(Contact c) {
        Account v = JSON.deserializeUntyped('{}');
    }
}
// next class
public class Sb_Nr_011 {
    public Account run(Contact c) {
        return JSON.deserializeUntyped('{}');
    }
}
// next class
public class Sb_Nr_012 {
    public void run(Contact c) {
        Object o = new List<String>{ JSON.deserializeUntyped('{}') };
    }
}
// next class
public class Sb_Nr_013 {
    public void run(Contact c) {
        String v = JSON.deserializeUntyped('{}');
    }
}
// next class
public class Sb_Nr_014 {
    public String run(Contact c) {
        return JSON.deserializeUntyped('{}');
    }
}
// next class
public class Sb_Nr_015 {
    public void run(Contact c) {
        Object o = new List<Integer>{ JSON.deserializeUntyped('{}') };
    }
}
// next class
public class Sb_Nr_016 {
    public void run(Contact c) {
        Integer v = JSON.deserializeUntyped('{}');
    }
}
// next class
public class Sb_Nr_017 {
    public Integer run(Contact c) {
        return JSON.deserializeUntyped('{}');
    }
}
// next class
public class Sb_Nr_018 {
    public void run(Contact c) {
        Object o = new List<Account>{ c.getSObject('Account') };
    }
}
// next class
public class Sb_Nr_019 {
    public void run(Contact c) {
        Account v = c.getSObject('Account');
    }
}
// next class
public class Sb_Nr_020 {
    public Account run(Contact c) {
        return c.getSObject('Account');
    }
}
// next class
public class Sb_Nr_021 {
    public void run(Contact c) {
        Object o = new List<String>{ c.getSObject('Account') };
    }
}
// next class
public class Sb_Nr_022 {
    public void run(Contact c) {
        String v = c.getSObject('Account');
    }
}
// next class
public class Sb_Nr_023 {
    public String run(Contact c) {
        return c.getSObject('Account');
    }
}
// next class
public class Sb_Nr_024 {
    public void run(Contact c) {
        Object o = new List<Integer>{ c.getSObject('Account') };
    }
}
// next class
public class Sb_Nr_025 {
    public void run(Contact c) {
        Integer v = c.getSObject('Account');
    }
}
// next class
public class Sb_Nr_026 {
    public Integer run(Contact c) {
        return c.getSObject('Account');
    }
}
// next class
public class Sb_Nr_027 {
    public void run(Contact c) {
        Object o = new List<Account>{ Schema.Account.SObjectType.newSObject() };
    }
}
// next class
public class Sb_Nr_028 {
    public void run(Contact c) {
        Account v = Schema.Account.SObjectType.newSObject();
    }
}
// next class
public class Sb_Nr_029 {
    public Account run(Contact c) {
        return Schema.Account.SObjectType.newSObject();
    }
}
// next class
public class Sb_Nr_030 {
    public void run(Contact c) {
        Object o = new List<String>{ Schema.Account.SObjectType.newSObject() };
    }
}
// next class
public class Sb_Nr_031 {
    public void run(Contact c) {
        String v = Schema.Account.SObjectType.newSObject();
    }
}
// next class
public class Sb_Nr_032 {
    public String run(Contact c) {
        return Schema.Account.SObjectType.newSObject();
    }
}
// next class
public class Sb_Nr_033 {
    public void run(Contact c) {
        Object o = new List<Integer>{ Schema.Account.SObjectType.newSObject() };
    }
}
// next class
public class Sb_Nr_034 {
    public void run(Contact c) {
        Integer v = Schema.Account.SObjectType.newSObject();
    }
}
// next class
public class Sb_Nr_035 {
    public Integer run(Contact c) {
        return Schema.Account.SObjectType.newSObject();
    }
}
// next class
public class Sb_Nr_036 {
    public void run(Contact c) {
        Object o = new List<Account>{ Type.forName('Account').newInstance() };
    }
}
// next class
public class Sb_Nr_037 {
    public void run(Contact c) {
        Account v = Type.forName('Account').newInstance();
    }
}
// next class
public class Sb_Nr_038 {
    public Account run(Contact c) {
        return Type.forName('Account').newInstance();
    }
}
// next class
public class Sb_Nr_039 {
    public void run(Contact c) {
        Object o = new List<String>{ Type.forName('Account').newInstance() };
    }
}
// next class
public class Sb_Nr_040 {
    public void run(Contact c) {
        String v = Type.forName('Account').newInstance();
    }
}
// next class
public class Sb_Nr_041 {
    public String run(Contact c) {
        return Type.forName('Account').newInstance();
    }
}
// next class
public class Sb_Nr_042 {
    public void run(Contact c) {
        Object o = new List<Integer>{ Type.forName('Account').newInstance() };
    }
}
// next class
public class Sb_Nr_043 {
    public void run(Contact c) {
        Integer v = Type.forName('Account').newInstance();
    }
}
// next class
public class Sb_Nr_044 {
    public Integer run(Contact c) {
        return Type.forName('Account').newInstance();
    }
}
// next class
public class Sb_Nr_045 {
    public void run(Contact c) {
        Object o = new List<Account>{ new List<SObject>().iterator().next() };
    }
}
// next class
public class Sb_Nr_046 {
    public void run(Contact c) {
        Account v = new List<SObject>().iterator().next();
    }
}
// next class
public class Sb_Nr_047 {
    public Account run(Contact c) {
        return new List<SObject>().iterator().next();
    }
}
// next class
public class Sb_Nr_048 {
    public void run(Contact c) {
        Object o = new List<String>{ new List<SObject>().iterator().next() };
    }
}
// next class
public class Sb_Nr_049 {
    public void run(Contact c) {
        String v = new List<SObject>().iterator().next();
    }
}
// next class
public class Sb_Nr_050 {
    public String run(Contact c) {
        return new List<SObject>().iterator().next();
    }
}
// next class
public class Sb_Nr_051 {
    public void run(Contact c) {
        Object o = new List<Integer>{ new List<SObject>().iterator().next() };
    }
}
// next class
public class Sb_Nr_052 {
    public void run(Contact c) {
        Integer v = new List<SObject>().iterator().next();
    }
}
// next class
public class Sb_Nr_053 {
    public Integer run(Contact c) {
        return new List<SObject>().iterator().next();
    }
}
// next class
public class Sb_Nr_054 {
    public void run(Contact c) {
        Object o = new List<Account>{ new List<Object>().iterator().next() };
    }
}
// next class
public class Sb_Nr_055 {
    public void run(Contact c) {
        Account v = new List<Object>().iterator().next();
    }
}
// next class
public class Sb_Nr_056 {
    public Account run(Contact c) {
        return new List<Object>().iterator().next();
    }
}
// next class
public class Sb_Nr_057 {
    public void run(Contact c) {
        Object o = new List<String>{ new List<Object>().iterator().next() };
    }
}
// next class
public class Sb_Nr_058 {
    public void run(Contact c) {
        String v = new List<Object>().iterator().next();
    }
}
// next class
public class Sb_Nr_059 {
    public String run(Contact c) {
        return new List<Object>().iterator().next();
    }
}
// next class
public class Sb_Nr_060 {
    public void run(Contact c) {
        Object o = new List<Integer>{ new List<Object>().iterator().next() };
    }
}
// next class
public class Sb_Nr_061 {
    public void run(Contact c) {
        Integer v = new List<Object>().iterator().next();
    }
}
// next class
public class Sb_Nr_062 {
    public Integer run(Contact c) {
        return new List<Object>().iterator().next();
    }
}
// next class
public class Sb_Nr_066 {
    public void run(Contact c) {
        Object o = new List<String>{ new Account().clone() };
    }
}
// next class
public class Sb_Nr_067 {
    public void run(Contact c) {
        String v = new Account().clone();
    }
}
// next class
public class Sb_Nr_068 {
    public String run(Contact c) {
        return new Account().clone();
    }
}
// next class
public class Sb_Nr_069 {
    public void run(Contact c) {
        Object o = new List<Integer>{ new Account().clone() };
    }
}
// next class
public class Sb_Nr_070 {
    public void run(Contact c) {
        Integer v = new Account().clone();
    }
}
// next class
public class Sb_Nr_071 {
    public Integer run(Contact c) {
        return new Account().clone();
    }
}
// next class
public class Sb_Nr_072 {
    public void run(Contact c) {
        Object o = new List<Account>{ Schema.SObjectType.Account };
    }
}
// next class
public class Sb_Nr_073 {
    public void run(Contact c) {
        Account v = Schema.SObjectType.Account;
    }
}
// next class
public class Sb_Nr_074 {
    public Account run(Contact c) {
        return Schema.SObjectType.Account;
    }
}
// next class
public class Sb_Nr_075 {
    public void run(Contact c) {
        Object o = new List<String>{ Schema.SObjectType.Account };
    }
}
// next class
public class Sb_Nr_076 {
    public void run(Contact c) {
        String v = Schema.SObjectType.Account;
    }
}
// next class
public class Sb_Nr_077 {
    public String run(Contact c) {
        return Schema.SObjectType.Account;
    }
}
// next class
public class Sb_Nr_078 {
    public void run(Contact c) {
        Object o = new List<Integer>{ Schema.SObjectType.Account };
    }
}
// next class
public class Sb_Nr_079 {
    public void run(Contact c) {
        Integer v = Schema.SObjectType.Account;
    }
}
// next class
public class Sb_Nr_080 {
    public Integer run(Contact c) {
        return Schema.SObjectType.Account;
    }
}
// next class
public class Sb_Nr_096 {
    public void run(Contact c) {
        String v = Trigger.new;
    }
}
// next class
public class Sb_Nr_097 {
    public String run(Contact c) {
        return Trigger.new;
    }
}
// next class
public class Sb_Nr_098 {
    public void run(Contact c) {
        Object o = new List<String>{ Trigger.new };
    }
}
// next class
public class Sb_Nr_099 {
    public void run(Contact c) {
        Account v = Trigger.new;
    }
}
// next class
public class Sb_Nr_100 {
    public Account run(Contact c) {
        return Trigger.new;
    }
}
// next class
public class Sb_Nr_101 {
    public void run(Contact c) {
        Object o = new List<Account>{ Trigger.new };
    }
}
// next class
public class Sb_Nr_102 {
    public void run(Contact c) {
        Map<Id,Account> v = Trigger.oldMap;
    }
}
// next class
public class Sb_Nr_103 {
    public Map<Id,Account> run(Contact c) {
        return Trigger.oldMap;
    }
}
// next class
public class Sb_Nr_104 {
    public void run(Contact c) {
        Object o = new List<Map<Id,Account>>{ Trigger.oldMap };
    }
}
// next class
public class Sb_Nr_108 {
    public void run(Contact c) {
        String v = Trigger.oldMap;
    }
}
// next class
public class Sb_Nr_109 {
    public String run(Contact c) {
        return Trigger.oldMap;
    }
}
// next class
public class Sb_Nr_110 {
    public void run(Contact c) {
        Object o = new List<String>{ Trigger.oldMap };
    }
}
// next class
public class Sb_Nr_111 {
    public void run(Contact c) {
        Account v = Trigger.oldMap;
    }
}
// next class
public class Sb_Nr_112 {
    public Account run(Contact c) {
        return Trigger.oldMap;
    }
}
// next class
public class Sb_Nr_113 {
    public void run(Contact c) {
        Object o = new List<Account>{ Trigger.oldMap };
    }
}
