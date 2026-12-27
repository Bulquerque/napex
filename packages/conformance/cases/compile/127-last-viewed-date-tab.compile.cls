public class Sb_ViewedRead {
    public static void run() {
        Datetime viewed = new Sb_Tabbed__c().LastViewedDate;
        Datetime referenced = new Sb_Tabbed__c().LastReferencedDate;
    }
}
// next class
public class Sb_ViewedAssign {
    public static void run() {
        Sb_Tabbed__c r = new Sb_Tabbed__c();
        r.LastViewedDate = Datetime.now();
    }
}
// next class
public class Sb_ReferencedConstructor {
    public static void run() {
        Sb_Tabbed__c r = new Sb_Tabbed__c(LastReferencedDate = Datetime.now());
    }
}
// next class
public class Sb_ViewedUntabbed {
    public static void run() {
        Datetime viewed = new Sb_Untabbed__c().LastViewedDate;
    }
}
