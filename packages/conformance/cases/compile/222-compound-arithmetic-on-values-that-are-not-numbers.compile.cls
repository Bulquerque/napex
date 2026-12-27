// The compound assignments on values that are not numbers.
public class Sb_ArAssign0 {
    public static void run() {
        Boolean b = true;
        b += 1;
    }
}
// next class
public class Sb_ArAssign1 {
    public static void run() {
        Boolean b = true;
        b -= 1;
    }
}
// next class
public class Sb_ArAssign2 {
    public static void run() {
        Boolean b = true;
        b *= 1;
    }
}
// next class
public class Sb_ArAssign3 {
    public static void run() {
        Boolean b = true;
        b /= 1;
    }
}
// next class
public class Sb_ArAssign4 {
    public static void run() {
        Integer i = 1;
        i += true;
    }
}
// next class
public class Sb_ArAssign5 {
    public static void run() {
        Integer i = 1;
        Boolean b = true;
        i -= b;
    }
}
// next class
public class Sb_ArAssign6 {
    public static void run() {
        Integer i = 1;
        LoggingLevel en = LoggingLevel.WARN;
        i *= en;
    }
}
// next class
public class Sb_ArAssign7 {
    public static void run() {
        Integer i = 1;
        String s = 'a';
        i /= s;
    }
}
// next class
public class Sb_ArAssign8 {
    public static void run() {
        Integer i = 1;
        String s = 'a';
        i += s;
    }
}
// next class
public class Sb_ArAssign9 {
    public static void run() {
        Integer i = 1;
        i -= 'a';
    }
}
// next class
public class Sb_ArAssign10 {
    public static void run() {
        String s = 'a';
        s -= 1;
    }
}
// next class
public class Sb_ArAssign11 {
    public static void run() {
        String s = 'a';
        s *= 2;
    }
}
// next class
public class Sb_ArAssign12 {
    public static void run() {
        String s = 'a';
        s /= 2;
    }
}
// next class
public class Sb_ArAssign13 {
    public static void run() {
        String s = 'a';
        s -= s;
    }
}
// next class
public class Sb_ArAssign14 {
    public static void run() {
        Object o = 1;
        o += 1;
    }
}
// next class
public class Sb_ArAssign15 {
    public static void run() {
        Object o = 1;
        o -= 1;
    }
}
// next class
public class Sb_ArAssign16 {
    public static void run() {
        Integer i = 1;
        Object o = 1;
        i += o;
    }
}
// next class
public class Sb_ArAssign17 {
    public static void run() {
        Integer i = 1;
        Object o = 1;
        i -= o;
    }
}
// next class
public class Sb_ArAssign18 {
    public static void run() {
        Integer i = 1;
        i += null;
    }
}
// next class
public class Sb_ArAssign19 {
    public static void run() {
        Integer i = 1;
        i -= null;
    }
}
// next class
public class Sb_ArAssign20 {
    public static void run() {
        Integer i = 1;
        i *= null;
    }
}
// next class
public class Sb_ArAssign21 {
    public static void run() {
        Integer i = 1;
        i /= null;
    }
}
// next class
public class Sb_ArAssign22 {
    public static void run() {
        Boolean b = true;
        b += null;
    }
}
// next class
public class Sb_ArAssign23 {
    public static void run() {
        String s = 'a';
        s -= null;
    }
}
// next class
public class Sb_ArAssign24 {
    public static void run() {
        LoggingLevel en = LoggingLevel.WARN;
        en += 1;
    }
}
// next class
public class Sb_ArAssign25 {
    public static void run() {
        Id id = UserInfo.getUserId();
        id += 1;
    }
}
// next class
public class Sb_ArAssign26 {
    public static void run() {
        Account a = new Account();
        a += 1;
    }
}
// next class
public class Sb_ArAssign27 {
    public static void run() {
        List<Integer> li = new List<Integer>();
        li += 1;
    }
}
// next class
public class Sb_ArAssign28 {
    public static void run() {
        Blob bl = Blob.valueOf('a');
        bl += bl;
    }
}
// next class
public class Sb_ArAssign29 {
    public static void run() {
        Integer i = 1;
        Date dt = Date.today();
        i += dt;
    }
}
// next class
public class Sb_ArAssign30 {
    public static void run() {
        Boolean b = true;
        Date dt = Date.today();
        dt += b;
    }
}
// next class
public class Sb_ArAssign31 {
    public static void run() {
        Date dt = Date.today();
        dt += 'a';
    }
}
// next class
public class Sb_ArAssign32 {
    public static void run() {
        Date dt = Date.today();
        dt *= 2;
    }
}
// next class
public class Sb_ArAssign33 {
    public static void run() {
        Date dt = Date.today();
        dt /= 2;
    }
}
// next class
public class Sb_ArAssign34 {
    public static void run() {
        Date dt = Date.today();
        dt += dt;
    }
}
// next class
public class Sb_ArAssign35 {
    public static void run() {
        Date dt = Date.today();
        dt -= dt;
    }
}
// next class
public class Sb_ArAssign36 {
    public static void run() {
        Datetime ts = Datetime.now();
        ts *= 1;
    }
}
// next class
public class Sb_ArAssign37 {
    public static void run() {
        Time tm = Time.newInstance(1, 1, 1, 1);
        tm /= 1;
    }
}
// next class
public class Sb_ArAssign38 {
    public static void run() {
        Date dt = Date.today();
        dt += null;
    }
}
// next class
public class Sb_ArAssign39 {
    public static void run() {
        Datetime ts = Datetime.now();
        ts -= null;
    }
}
// next class
public class Sb_ArAssign40 {
    public static void run() {
        Boolean b = true;
        b += b;
    }
}
// next class
public class Sb_ArAssign41 {
    public static void run() {
        Object o = 1;
        o += o;
    }
}
// next class
public class Sb_ArAssignField {
    public static void run() {
        new Account().IsDeleted += 1;
    }
}
// next class
public class Sb_ArAssignElement {
    public static void run() {
        List<Boolean> l = new List<Boolean>{ true }; l[0] += 1;
    }
}
// next class
public class Sb_ArAssignVoid {
    public static void run() {
        Integer n = 0; n += System.debug(1);
    }
}
