// An aggregate function in a static query of custom metadata.
public class Sb_MdtAgg001 {
    static void run() {
        List<AggregateResult> rows = [SELECT COUNT(Id) c FROM Sb_Setting__mdt];
    }
}
// next class
public class Sb_MdtAgg002 {
    static void run() {
        List<AggregateResult> rows = [SELECT Note__c n, MAX(Count__c) m FROM Sb_Setting__mdt GROUP BY Note__c];
    }
}
// next class
public class Sb_MdtAgg003 {
    static void run() {
        List<AggregateResult> rows = [SELECT COUNT(Group__r.DeveloperName) c FROM Sb_NpspItem__mdt];
    }
}
// next class
public class Sb_MdtAgg004 {
    static void run() {
        Integer n = [SELECT COUNT() FROM Sb_Setting__mdt];
    }
}
