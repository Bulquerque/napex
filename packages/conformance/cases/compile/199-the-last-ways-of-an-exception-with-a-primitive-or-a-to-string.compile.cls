public class Sb_UnmarkedOverrideToStringException extends Exception {
    override String toString() { return null; }
}
// next class
public class Sb_CastOwn {
    public class Sb_OwnException extends Exception {}
    public static void run() {
        Sb_OwnException x = (Sb_OwnException) 1;
    }
}
// next class
public class Sb_CastOwnBack {
    public class Sb_OwnException extends Exception {}
    public static void run() {
        Integer x = (Integer) new Sb_OwnException();
    }
}
// next class
public class Sb_CastOwnAssigned {
    public class Sb_OwnException extends Exception {}
    public static void run() {
        Sb_OwnException x = 'a';
    }
}
// next class
public class Sb_CastOwnBackAssigned {
    public class Sb_OwnException extends Exception {}
    public static void run() {
        String x = new Sb_OwnException();
    }
}
