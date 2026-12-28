// System.runAs takes a System.Version, its type written with the namespace.
@IsTest
public class Sb_RunAs_Qualified {
    static void run() {
        System.Version v = new System.Version(1, 0);
        System.runAs(v) {}
    }
}
// next class
@IsTest
public class Sb_RunAs_New {
    static void run() {
        System.runAs(new System.Version(1, 0)) {}
    }
}
