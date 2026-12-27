public class Sb_TextToRecord {
    public static void take(SObject value) {}
    public static void run(String text) {
        take(text);
    }
}
// next class
public class Sb_TextToIterable {
    public static void take(Iterable<Id> value) {}
    public static void run(String text) {
        take(text);
    }
}
// next class
public class Sb_TextToNeither {
    public static void take(SObject value) {}
    public static void take(Iterable<Id> value) {}
    public static void run(String text) {
        take(text);
    }
}
// next class
public class Sb_IdToNeither {
    public static void take(SObject value) {}
    public static void take(Iterable<Id> value) {}
    public static void run(Id key) {
        take(key);
    }
}
// next class
public class Sb_TextAmongFive {
    public static void take(Id value) {}
    public static void take(SObject value) {}
    public static void take(List<SObject> value) {}
    public static void take(Map<Id, SObject> value) {}
    public static void take(Iterable<Id> value) {}
    public static void run(String text) {
        take(text);
        take('abc');
        take('');
    }
}
// next class
public class Sb_TextCrossed {
    public static void take(Id first, Object second) {}
    public static void take(Object first, Id second) {}
    public static void run(String text) {
        take(text, text);
    }
}
// next class
public class Sb_TextPairOneId {
    public static void take(Id first, SObject second) {}
    public static void take(SObject first, Id second) {}
    public static void run(String text, Account record) {
        take(text, record);
        take(record, text);
    }
}
// next class
public class Sb_NullIdOrRecord {
    public static void take(Id value) {}
    public static void take(SObject value) {}
    public static void run() {
        take(null);
    }
}
