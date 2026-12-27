public class Sb_RecordIdToRecord {
    public static void take(Account value) {}
    public static void take(Contact value) {}
    public static void run(SObject record) {
        take(record.Id);
    }
}
// next class
public class Sb_RecordIdToNeither {
    public static void take(SObject value) {}
    public static void take(Iterable<Id> value) {}
    public static void run(SObject record) {
        take(record.Id);
    }
}
// next class
public class Sb_RecordGetAmong {
    public static void take(Id value) {}
    public static void take(String value) {}
    public static void run(SObject record) {
        take(record.get('Id'));
    }
}
// next class
public class Sb_RecordIdValue {
    public static void run(SObject record) {
        Id key = record.Id;
        String text = record?.Id;
        Integer count = record.Id;
    }
}
