// the names of a duplicate signature builder: say what the case shows, then one class after each line "// next class".
public class Sb_SigName001 {
    static void run() {
        System.QueueableDuplicateSignature.Builder b = QueueableDuplicateSignature.Builder();
    }
}
// next class
public class Sb_SigName002 {
    static void run() {
        QueueableDuplicateSignature.Builder b;
    }
}
// next class
public class Sb_SigName003 {
    static void run() {
        Object b = new QueueableDuplicateSignature.Builder();
    }
}
// next class
public class Sb_SigName004 {
    static void run() {
        System.QueueableDuplicateSignature.Builder b = new System.QueueableDuplicateSignature.Builder();
    }
}
// next class
public class Sb_SigName005 {
    static void run() {
        QueueableDuplicateSignature s = QueueableDuplicateSignature.Builder().build();
    }
}
// next class
public class Sb_SigName006 {
    static void run() {
        List<QueueableDuplicateSignature.Builder> b;
    }
}
