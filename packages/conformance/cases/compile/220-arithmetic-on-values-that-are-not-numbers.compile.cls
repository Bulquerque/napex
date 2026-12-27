// Minus, times, divide and plus on a value that is not a number.
public class Sb_ArBin0 {
    public static void run() {
        Integer r = true + 1;
    }
}
// next class
public class Sb_ArBin1 {
    public static void run() {
        Integer r = LoggingLevel.WARN + 1;
    }
}
// next class
public class Sb_ArBin2 {
    public static void run() {
        Boolean b = true;
        Object r = b - 1;
    }
}
// next class
public class Sb_ArBin3 {
    public static void run() {
        Boolean b = true;
        Object r = 1 - b;
    }
}
// next class
public class Sb_ArBin4 {
    public static void run() {
        Boolean b = true;
        Object r = b * 2;
    }
}
// next class
public class Sb_ArBin5 {
    public static void run() {
        Boolean b = true;
        Object r = 2 / b;
    }
}
// next class
public class Sb_ArBin6 {
    public static void run() {
        Boolean b = true;
        Object r = b + b;
    }
}
// next class
public class Sb_ArBin7 {
    public static void run() {
        Boolean b = true;
        Object r = b - b;
    }
}
// next class
public class Sb_ArBin8 {
    public static void run() {
        String s = 'a';
        Object r = s - 1;
    }
}
// next class
public class Sb_ArBin9 {
    public static void run() {
        String s = 'a';
        Object r = s * 2;
    }
}
// next class
public class Sb_ArBin10 {
    public static void run() {
        String s = 'a';
        Object r = 2 / s;
    }
}
// next class
public class Sb_ArBin11 {
    public static void run() {
        String s = 'a';
        Object r = s - s;
    }
}
// next class
public class Sb_ArBin12 {
    public static void run() {
        LoggingLevel en = LoggingLevel.WARN;
        Object r = en - 1;
    }
}
// next class
public class Sb_ArBin13 {
    public static void run() {
        LoggingLevel en = LoggingLevel.WARN;
        Object r = en + en;
    }
}
// next class
public class Sb_ArBin14 {
    public static void run() {
        Object o = 1;
        Object r = o - 1;
    }
}
// next class
public class Sb_ArBin15 {
    public static void run() {
        Object o = 1;
        Object r = o + 1;
    }
}
// next class
public class Sb_ArBin16 {
    public static void run() {
        Object o = 1;
        Object r = 1 + o;
    }
}
// next class
public class Sb_ArBin17 {
    public static void run() {
        Object o = 1;
        Object r = o * o;
    }
}
// next class
public class Sb_ArBin18 {
    public static void run() {
        Object r = null - 1;
    }
}
// next class
public class Sb_ArBin19 {
    public static void run() {
        Object r = 1 - null;
    }
}
// next class
public class Sb_ArBin20 {
    public static void run() {
        Object r = null + 1;
    }
}
// next class
public class Sb_ArBin21 {
    public static void run() {
        Object r = 1 + null;
    }
}
// next class
public class Sb_ArBin22 {
    public static void run() {
        Object r = null * 2;
    }
}
// next class
public class Sb_ArBin23 {
    public static void run() {
        Object r = 2 / null;
    }
}
// next class
public class Sb_ArBin24 {
    public static void run() {
        Object r = null + null;
    }
}
// next class
public class Sb_ArBin25 {
    public static void run() {
        Object r = null - null;
    }
}
// next class
public class Sb_ArBin26 {
    public static void run() {
        Id id = UserInfo.getUserId();
        Object r = id + 1;
    }
}
// next class
public class Sb_ArBin27 {
    public static void run() {
        Id id = UserInfo.getUserId();
        Object r = id - 1;
    }
}
// next class
public class Sb_ArBin28 {
    public static void run() {
        Blob bl = Blob.valueOf('a');
        Object r = bl + 1;
    }
}
// next class
public class Sb_ArBin29 {
    public static void run() {
        Account a = new Account();
        Object r = a + 1;
    }
}
// next class
public class Sb_ArBin30 {
    public static void run() {
        SObject so = new Account();
        Object r = so - 1;
    }
}
// next class
public class Sb_ArBin31 {
    public static void run() {
        List<Integer> li = new List<Integer>();
        Object r = li + 1;
    }
}
// next class
public class Sb_ArBin32 {
    public static void run() {
        List<Integer> li = new List<Integer>();
        Object r = li + li;
    }
}
// next class
public class Sb_ArBin33 {
    public static void run() {
        Set<Integer> se = new Set<Integer>();
        Object r = se - se;
    }
}
// next class
public class Sb_ArBin34 {
    public static void run() {
        Map<String, Integer> mp = new Map<String, Integer>();
        Object r = mp * 2;
    }
}
// next class
public class Sb_ArBin35 {
    public static void run() {
        Type ty = String.class;
        Object r = ty + 1;
    }
}
// next class
public class Sb_ArBin36 {
    public static void run() {
        Boolean b = true;
        Object r = b + null;
    }
}
// next class
public class Sb_ArBin37 {
    public static void run() {
        String s = 'a';
        Object r = null - s;
    }
}
// next class
public class Sb_ArBin38 {
    public static void run() {
        Object o = 1;
        Object r = o + null;
    }
}
// next class
public class Sb_ArBin39 {
    public static void run() {
        Boolean b = true;
        Object o = 1;
        Object r = b - o;
    }
}
// next class
public class Sb_ArUserClass {
    public static void run() {
        Object r = new Sb_ArUserClass() + 1;
    }
}
// next class
public class Sb_ArUserEnum {
    public enum Hue { RED }
    public static void run() {
        Object r = Hue.RED - 1;
    }
}
// next class
public class Sb_ArVoid {
    public static void run() {
        Object r = System.debug(1) + 1;
    }
}
// next class
public class Sb_ArVoidMinus {
    public static void run() {
        Object r = 1 - System.debug(1);
    }
}
// next class
public class Sb_ArField {
    public static void run() {
        Object r = new Account().Name - 1;
    }
}
// next class
public class Sb_ArBoolField {
    public static void run() {
        Object r = new Account().IsDeleted + 1;
    }
}
// next class
public class Sb_ArDateField {
    public static void run() {
        Object r = new Account().CreatedDate * 1;
    }
}
