public class Sb_OnlyTypeGivenPerm {
    static void take(Schema.SObjectType x) {}
    public static void run() {
        take(ObjectPermissions.SObjectType);
    }
}
// next class
public class Sb_OnlyTypeGivenFieldSpelling {
    static void take(Schema.SObjectType x) {}
    public static void run() {
        take(ObjectPermissions.SobjectType);
    }
}
// next class
public class Sb_OnlyFieldGivenPerm {
    static void take(Schema.SObjectField x) {}
    public static void run() {
        take(ObjectPermissions.SObjectType);
    }
}
// next class
public class Sb_OnlyFieldGivenSchema {
    static void take(Schema.SObjectField x) {}
    public static void run() {
        take(Schema.ObjectPermissions.SObjectType);
    }
}
// next class
public class Sb_OnlyFieldGivenAccount {
    static void take(Schema.SObjectField x) {}
    public static void run() {
        take(Account.SObjectType);
    }
}
