// String concatenation and arithmetic on dates that the org may take.
public class Sb_ArValid0 {
    public static void run() {
        String s = 'a';
        String r = s + 1;
    }
}
// next class
public class Sb_ArValid1 {
    public static void run() {
        String s = 'a';
        String r = 1 + s;
    }
}
// next class
public class Sb_ArValid2 {
    public static void run() {
        String s = 'a';
        String r = s + 1L;
    }
}
// next class
public class Sb_ArValid3 {
    public static void run() {
        String s = 'a';
        String r = s + 1.5;
    }
}
// next class
public class Sb_ArValid4 {
    public static void run() {
        String s = 'a';
        String r = s + 1.5d;
    }
}
// next class
public class Sb_ArValid5 {
    public static void run() {
        String s = 'a';
        Boolean b = true;
        String r = s + b;
    }
}
// next class
public class Sb_ArValid6 {
    public static void run() {
        String s = 'a';
        Boolean b = true;
        String r = b + s;
    }
}
// next class
public class Sb_ArValid7 {
    public static void run() {
        String s = 'a';
        String r = s + null;
    }
}
// next class
public class Sb_ArValid8 {
    public static void run() {
        String s = 'a';
        String r = null + s;
    }
}
// next class
public class Sb_ArValid9 {
    public static void run() {
        String s = 'a';
        Object o = 1;
        String r = s + o;
    }
}
// next class
public class Sb_ArValid10 {
    public static void run() {
        String s = 'a';
        Object o = 1;
        String r = o + s;
    }
}
// next class
public class Sb_ArValid11 {
    public static void run() {
        String s = 'a';
        Date dt = Date.today();
        String r = s + dt;
    }
}
// next class
public class Sb_ArValid12 {
    public static void run() {
        String s = 'a';
        Date dt = Date.today();
        String r = dt + s;
    }
}
// next class
public class Sb_ArValid13 {
    public static void run() {
        String s = 'a';
        Datetime ts = Datetime.now();
        String r = ts + s;
    }
}
// next class
public class Sb_ArValid14 {
    public static void run() {
        String s = 'a';
        Time tm = Time.newInstance(1, 1, 1, 1);
        String r = tm + s;
    }
}
// next class
public class Sb_ArValid15 {
    public static void run() {
        String s = 'a';
        LoggingLevel en = LoggingLevel.WARN;
        String r = s + en;
    }
}
// next class
public class Sb_ArValid16 {
    public static void run() {
        String s = 'a';
        LoggingLevel en = LoggingLevel.WARN;
        String r = en + s;
    }
}
// next class
public class Sb_ArValid17 {
    public static void run() {
        String s = 'a';
        Id id = UserInfo.getUserId();
        String r = s + id;
    }
}
// next class
public class Sb_ArValid18 {
    public static void run() {
        String s = 'a';
        Id id = UserInfo.getUserId();
        String r = id + s;
    }
}
// next class
public class Sb_ArValid19 {
    public static void run() {
        Id id = UserInfo.getUserId();
        String r = id + id;
    }
}
// next class
public class Sb_ArValid20 {
    public static void run() {
        String s = 'a';
        Blob bl = Blob.valueOf('a');
        String r = s + bl;
    }
}
// next class
public class Sb_ArValid21 {
    public static void run() {
        String s = 'a';
        Blob bl = Blob.valueOf('a');
        String r = bl + s;
    }
}
// next class
public class Sb_ArValid22 {
    public static void run() {
        String s = 'a';
        Account a = new Account();
        String r = s + a;
    }
}
// next class
public class Sb_ArValid23 {
    public static void run() {
        String s = 'a';
        Account a = new Account();
        String r = a + s;
    }
}
// next class
public class Sb_ArValid24 {
    public static void run() {
        String s = 'a';
        List<Integer> li = new List<Integer>();
        String r = s + li;
    }
}
// next class
public class Sb_ArValid25 {
    public static void run() {
        String s = 'a';
        List<Integer> li = new List<Integer>();
        String r = li + s;
    }
}
// next class
public class Sb_ArValid26 {
    public static void run() {
        String s = 'a';
        Map<String, Integer> mp = new Map<String, Integer>();
        String r = s + mp;
    }
}
// next class
public class Sb_ArValid27 {
    public static void run() {
        String s = 'a';
        Set<Integer> se = new Set<Integer>();
        String r = se + s;
    }
}
// next class
public class Sb_ArValid28 {
    public static void run() {
        String s = 'a';
        Type ty = String.class;
        String r = s + ty;
    }
}
// next class
public class Sb_ArValid29 {
    public static void run() {
        String s = 'a';
        String r = s + s;
    }
}
// next class
public class Sb_ArValid30 {
    public static void run() {
        String s = 'a';
        s += 1;
    }
}
// next class
public class Sb_ArValid31 {
    public static void run() {
        String s = 'a';
        Boolean b = true;
        s += b;
    }
}
// next class
public class Sb_ArValid32 {
    public static void run() {
        String s = 'a';
        s += null;
    }
}
// next class
public class Sb_ArValid33 {
    public static void run() {
        String s = 'a';
        Object o = 1;
        s += o;
    }
}
// next class
public class Sb_ArValid34 {
    public static void run() {
        String s = 'a';
        Date dt = Date.today();
        s += dt;
    }
}
// next class
public class Sb_ArValid35 {
    public static void run() {
        String s = 'a';
        LoggingLevel en = LoggingLevel.WARN;
        s += en;
    }
}
// next class
public class Sb_ArValid36 {
    public static void run() {
        String s = 'a';
        Account a = new Account();
        s += a;
    }
}
// next class
public class Sb_ArValid37 {
    public static void run() {
        String s = 'a';
        List<Integer> li = new List<Integer>();
        s += li;
    }
}
// next class
public class Sb_ArValid38 {
    public static void run() {
        String s = 'a';
        s += s;
    }
}
// next class
public class Sb_ArValid39 {
    public static void run() {
        String s = 'a';
        Id id = UserInfo.getUserId();
        s += id;
    }
}
// next class
public class Sb_ArValid40 {
    public static void run() {
        String s = 'a';
        Blob bl = Blob.valueOf('a');
        s += bl;
    }
}
// next class
public class Sb_ArValid41 {
    public static void run() {
        String s = 'a';
        s += System.debug(1);
    }
}
// next class
public class Sb_ArValid42 {
    public static void run() {
        String s = 'a';
        String r = s + System.debug(1);
    }
}
// next class
public class Sb_ArValid43 {
    public static void run() {
        Id id = UserInfo.getUserId();
        id += 'a';
    }
}
// next class
public class Sb_ArValid44 {
    public static void run() {
        Id id = UserInfo.getUserId();
        id += 1;
    }
}
// next class
public class Sb_ArValid45 {
    public static void run() {
        Object o = 1;
        o += 'a';
    }
}
// next class
public class Sb_ArValid46 {
    public static void run() {
        Boolean b = true;
        b += 'a';
    }
}
// next class
public class Sb_ArValid47 {
    public static void run() {
        Integer i = 1;
        i += 'a';
    }
}
// next class
public class Sb_ArValid48 {
    public static void run() {
        String s = 'a';
        Date dt = Date.today();
        dt += s;
    }
}
// next class
public class Sb_ArValid49 {
    public static void run() {
        String s = 'a';
        LoggingLevel en = LoggingLevel.WARN;
        en += s;
    }
}
// next class
public class Sb_ArValid50 {
    public static void run() {
        Date dt = Date.today();
        dt += 1;
    }
}
// next class
public class Sb_ArValid51 {
    public static void run() {
        Date dt = Date.today();
        dt -= 1;
    }
}
// next class
public class Sb_ArValid52 {
    public static void run() {
        Datetime ts = Datetime.now();
        ts += 1;
    }
}
// next class
public class Sb_ArValid53 {
    public static void run() {
        Datetime ts = Datetime.now();
        ts -= 1L;
    }
}
// next class
public class Sb_ArValid54 {
    public static void run() {
        Time tm = Time.newInstance(1, 1, 1, 1);
        tm += 1;
    }
}
// next class
public class Sb_ArValid55 {
    public static void run() {
        Time tm = Time.newInstance(1, 1, 1, 1);
        tm -= 1L;
    }
}
// next class
public class Sb_ArValid56 {
    public static void run() {
        Long g = 1L;
        Date dt = Date.today();
        dt += g;
    }
}
// next class
public class Sb_ArValid57 {
    public static void run() {
        Decimal d = 1.5;
        Datetime ts = Datetime.now();
        ts += d;
    }
}
// next class
public class Sb_ArValid58 {
    public static void run() {
        Double f = 1.5d;
        Datetime ts = Datetime.now();
        ts += f;
    }
}
// next class
public class Sb_ArValid59 {
    public static void run() {
        Decimal d = 1.5;
        Date dt = Date.today();
        dt += d;
    }
}
// next class
public class Sb_ArValid60 {
    public static void run() {
        Double f = 1.5d;
        Date dt = Date.today();
        dt += f;
    }
}
// next class
public class Sb_ArValid61 {
    public static void run() {
        Decimal d = 1.5;
        Time tm = Time.newInstance(1, 1, 1, 1);
        tm += d;
    }
}
// next class
public class Sb_ArValid62 {
    public static void run() {
        Double f = 1.5d;
        Time tm = Time.newInstance(1, 1, 1, 1);
        tm += f;
    }
}
