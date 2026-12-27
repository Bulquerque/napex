// A returned SObject or query result where the method returns something else.
public class Sb_Rq_00 {
    public Account run(SObject v) {
        return v;
    }
}
// next class
public class Sb_Rq_01 {
    public Contact run(Account v) {
        return v;
    }
}
// next class
public class Sb_Rq_02 {
    public String run(Account v) {
        return v;
    }
}
// next class
public class Sb_Rq_03 {
    public Account run(String v) {
        return v;
    }
}
// next class
public class Sb_Rq_04 {
    public Account run(List<SObject> v) {
        return v;
    }
}
// next class
public class Sb_Rq_05 {
    public List<Account> run(List<SObject> v) {
        return v;
    }
}
// next class
public class Sb_Rq_06 {
    public List<Contact> run(List<Account> v) {
        return v;
    }
}
// next class
public class Sb_Rq_07 {
    public List<Account> run(Account v) {
        return v;
    }
}
// next class
public class Sb_Rq_08 {
    public Account run(List<Account> v) {
        return v;
    }
}
// next class
public class Sb_Rq_09 {
    public Account run(Map<Id,SObject> v) {
        return v;
    }
}
// next class
public class Sb_Rq_10 {
    public Contact run() {
        return [SELECT Id FROM Account LIMIT 1];
    }
}
// next class
public class Sb_Rq_11 {
    public List<Contact> run() {
        return [SELECT Id FROM Account];
    }
}
// next class
public class Sb_Rq_12 {
    public String run() {
        return [SELECT Id FROM Account LIMIT 1];
    }
}
// next class
public class Sb_Rq_13 {
    public List<String> run() {
        return [SELECT Id FROM Account];
    }
}
// next class
public class Sb_Rq_14 {
    public Set<Account> run() {
        return [SELECT Id FROM Account];
    }
}
// next class
public class Sb_Rq_15 {
    public String run() {
        return [SELECT COUNT() FROM Account];
    }
}
// next class
public class Sb_Rq_16 {
    public Account run() {
        return [SELECT COUNT() FROM Account];
    }
}
// next class
public class Sb_Rq_17 {
    public List<Account> run() {
        return [SELECT COUNT() FROM Account];
    }
}
// next class
public class Sb_Rq_18 {
    public List<Id> run() {
        return [SELECT Id FROM Account];
    }
}
// next class
public class Sb_Rq_19 {
    public Id run() {
        return [SELECT Id FROM Account LIMIT 1];
    }
}
