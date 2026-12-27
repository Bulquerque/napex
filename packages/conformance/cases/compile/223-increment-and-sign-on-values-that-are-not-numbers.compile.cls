// Increment, decrement, unary minus and unary plus on values that are not numbers.
public class Sb_ArUnary0 {
    public static void run() {
        Boolean b = true;
        b++;
    }
}
// next class
public class Sb_ArUnary1 {
    public static void run() {
        Boolean b = true;
        b--;
    }
}
// next class
public class Sb_ArUnary2 {
    public static void run() {
        Boolean b = true;
        ++b;
    }
}
// next class
public class Sb_ArUnary3 {
    public static void run() {
        Boolean b = true;
        --b;
    }
}
// next class
public class Sb_ArUnary4 {
    public static void run() {
        String s = 'a';
        s++;
    }
}
// next class
public class Sb_ArUnary5 {
    public static void run() {
        Object o = 1;
        o++;
    }
}
// next class
public class Sb_ArUnary6 {
    public static void run() {
        LoggingLevel en = LoggingLevel.WARN;
        en++;
    }
}
// next class
public class Sb_ArUnary7 {
    public static void run() {
        Id id = UserInfo.getUserId();
        id++;
    }
}
// next class
public class Sb_ArUnary8 {
    public static void run() {
        Account a = new Account();
        a++;
    }
}
// next class
public class Sb_ArUnary9 {
    public static void run() {
        List<Integer> li = new List<Integer>();
        li++;
    }
}
// next class
public class Sb_ArUnary10 {
    public static void run() {
        Blob bl = Blob.valueOf('a');
        bl--;
    }
}
// next class
public class Sb_ArUnary11 {
    public static void run() {
        Boolean b = true;
        Object r = -b;
    }
}
// next class
public class Sb_ArUnary12 {
    public static void run() {
        String s = 'a';
        Object r = -s;
    }
}
// next class
public class Sb_ArUnary13 {
    public static void run() {
        Object o = 1;
        Object r = -o;
    }
}
// next class
public class Sb_ArUnary14 {
    public static void run() {
        LoggingLevel en = LoggingLevel.WARN;
        Object r = -en;
    }
}
// next class
public class Sb_ArUnary15 {
    public static void run() {
        Object r = -null;
    }
}
// next class
public class Sb_ArUnary16 {
    public static void run() {
        Id id = UserInfo.getUserId();
        Object r = -id;
    }
}
// next class
public class Sb_ArUnary17 {
    public static void run() {
        Account a = new Account();
        Object r = -a;
    }
}
// next class
public class Sb_ArUnary18 {
    public static void run() {
        List<Integer> li = new List<Integer>();
        Object r = -li;
    }
}
// next class
public class Sb_ArUnary19 {
    public static void run() {
        Object r = -true;
    }
}
// next class
public class Sb_ArUnary20 {
    public static void run() {
        Datetime ts = Datetime.now();
        Object r = -ts;
    }
}
// next class
public class Sb_ArUnary21 {
    public static void run() {
        Time tm = Time.newInstance(1, 1, 1, 1);
        Object r = -tm;
    }
}
// next class
public class Sb_ArUnary22 {
    public static void run() {
        Boolean b = true;
        Object r = +b;
    }
}
// next class
public class Sb_ArUnary23 {
    public static void run() {
        String s = 'a';
        Object r = +s;
    }
}
// next class
public class Sb_ArUnary24 {
    public static void run() {
        Object o = 1;
        Object r = +o;
    }
}
// next class
public class Sb_ArUnary25 {
    public static void run() {
        Object r = +null;
    }
}
// next class
public class Sb_ArUnary26 {
    public static void run() {
        Date dt = Date.today();
        Object r = +dt;
    }
}
// next class
public class Sb_ArUnary27 {
    public static void run() {
        Object r = null++;
    }
}
// next class
public class Sb_ArUnaryField {
    public static void run() {
        new Account().Name++;
    }
}
// next class
public class Sb_ArUnaryElement {
    public static void run() {
        List<String> l = new List<String>{ 'a' }; l[0]++;
    }
}
// next class
public class Sb_ArUnaryVoid {
    public static void run() {
        Object r = -System.debug(1);
    }
}
