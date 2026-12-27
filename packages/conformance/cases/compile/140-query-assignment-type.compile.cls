// A query of the wrong type given to a local variable and to a field in a method, to compare with what a class field's first value reports.
public class LocalQueryToText {
    void run() {
        String a = [SELECT Id FROM Account LIMIT 1];
    }
}
// next class
public class LocalQueryOtherObject {
    void run() {
        Contact a = [SELECT Id FROM Account LIMIT 1];
    }
}
// next class
public class AssignedQueryToText {
    String a;
    void run() {
        a = [SELECT Id FROM Account LIMIT 1];
    }
}
// next class
public class LocalValueOnLaterLine {
    void run() {
        Integer a =
            'one';
    }
}
