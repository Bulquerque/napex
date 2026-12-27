// An SObject held where one object type is declared.
public class Sb_LocalFromSObject {
    void run() {
        SObject s = new Account();
        Account a = s;
    }
}
// next class
public class Sb_AssignFromSObject {
    void run() {
        SObject s = new Account();
        Account a;
        a = s;
    }
}
// next class
public class Sb_ParamFromSObject {
    void run(SObject s) {
        Account a = s;
    }
}
// next class
public class Sb_FieldAssignedSObject {
    Account a;
    void run(SObject s) {
        this.a = s;
    }
}
// next class
public class Sb_IndexFromSObjects {
    void run() {
        List<SObject> l = new List<SObject>();
        Account a = l[0];
    }
}
// next class
public class Sb_GetFromSObjects {
    void run() {
        List<SObject> l = new List<SObject>();
        Account a = l.get(0);
    }
}
// next class
public class Sb_MapGetSObject {
    void run() {
        Map<Id, SObject> m = new Map<Id, SObject>();
        Account a = m.get(null);
    }
}
// next class
public class Sb_CastFromSObject {
    void run() {
        SObject s = new Account();
        Account a = (Account) s;
    }
}
// next class
public class Sb_SObjectFromRecord {
    void run() {
        SObject s = new Account();
        Account a = new Account();
        s = a;
    }
}
// next class
public class Sb_DynamicQuery {
    void run() {
        Account a = Database.query('SELECT Id FROM Account LIMIT 1');
    }
}
// next class
public class Sb_RecordClone {
    void run() {
        Account a = new Account();
        Account b = a.clone();
    }
}
// next class
public class Sb_EachRecord {
    void run() {
        for (Account a : new List<SObject>()) {}
    }
}
// next class
public class Sb_TernarySObject {
    void run() {
        SObject s = new Account();
        Account a = true ? s : null;
    }
}
