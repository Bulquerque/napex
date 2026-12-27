public class Sb_PermTypeToType {
    public static void run() {
        Schema.SObjectType t = ObjectPermissions.SObjectType;
    }
}
// next class
public class Sb_PermTypeToField {
    public static void run() {
        Schema.SObjectField f = ObjectPermissions.SObjectType;
    }
}
// next class
public class Sb_PermFieldSpellingToType {
    public static void run() {
        Schema.SObjectType t = ObjectPermissions.SobjectType;
    }
}
// next class
public class Sb_PermSchemaToType {
    public static void run() {
        Schema.SObjectType t = Schema.ObjectPermissions.SObjectType;
    }
}
// next class
public class Sb_PermDescribeLength {
    public static void run() {
        Integer n = ObjectPermissions.SObjectType.getDescribe().getLength();
    }
}
// next class
public class Sb_PermStaticGet {
    public static void run() {
        Schema.SObjectType t = ObjectPermissions.getSObjectType();
    }
}
// next class
public class Sb_PermCompare {
    public static void run() {
        Boolean b = ObjectPermissions.SObjectType == new ObjectPermissions().getSObjectType();
    }
}
// next class
public class Sb_RecordTypeToType {
    public static void run() {
        Schema.SObjectType t = RecordType.SObjectType;
    }
}
// next class
public class Sb_AccountTypeToType {
    public static void run() {
        Schema.SObjectType t = Account.SObjectType;
    }
}
