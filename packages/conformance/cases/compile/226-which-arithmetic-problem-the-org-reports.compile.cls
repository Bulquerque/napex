// Which problem and line the org reports when arithmetic problems nest or stand beside others.
public class Sb_ArOrder0 {
    public static void run() {
        Boolean b = true;
        Object r = b
        -
        1;
    }
}
// next class
public class Sb_ArOrder1 {
    public static void run() {
        Boolean b = true;
        Object r = 1
        *
        b;
    }
}
// next class
public class Sb_ArOrder2 {
    public static void run() {
        Boolean b = true;
        Object r = -
        b;
    }
}
// next class
public class Sb_ArOrder3 {
    public static void run() {
        Boolean b = true;
        b
        ++;
    }
}
// next class
public class Sb_ArOrder4 {
    public static void run() {
        Boolean b = true;
        ++
        b;
    }
}
// next class
public class Sb_ArOrder5 {
    public static void run() {
        Integer i = 1;
        i
        +=
        true;
    }
}
// next class
public class Sb_ArOrder6 {
    public static void run() {
        Boolean b = true;
        Object r = (b -
        1) +
        2;
    }
}
// next class
public class Sb_ArOrder7 {
    public static void run() {
        Boolean b = true;
        Object r = 2 +
        (1
        - b);
    }
}
// next class
public class Sb_ArOrder8 {
    public static void run() {
        String s = 'a';
        Boolean b = true;
        Object r = (b - 1)
        * (s - 1);
    }
}
// next class
public class Sb_ArOrder9 {
    public static void run() {
        Boolean b = true;
        Object r = -
        (b
        - 1);
    }
}
// next class
public class Sb_ArOrder10 {
    public static void run() {
        Boolean b = true;
        Object r = !(b
        - 1);
    }
}
// next class
public class Sb_ArOrder11 {
    public static void run() {
        Boolean b = true;
        Object r = (b
        - 1) && true;
    }
}
// next class
public class Sb_ArOrder12 {
    public static void run() {
        Integer i = 1;
        Object r = !i
        - 1;
    }
}
// next class
public class Sb_ArOrder13 {
    public static void run() {
        Boolean b = true;
        Object r = zzz
        - b;
    }
}
// next class
public class Sb_ArOrder14 {
    public static void run() {
        Boolean b = true;
        Object r = b
        - zzz;
    }
}
// next class
public class Sb_ArOrder15 {
    public static void run() {
        Boolean b = true;
        String r =
        b - 1;
    }
}
// next class
public class Sb_ArOrder16 {
    public static void run() {
        Boolean b = true;
        String r =
        -b;
    }
}
// next class
public class Sb_ArOrder17 {
    public static void run() {
        Boolean b = true;
        Integer r = 1;
        r =
        b - 1;
    }
}
// next class
public class Sb_ArOrder18 {
    public static void run() {
        Boolean b = true;
        System.debug(
        b - 1);
    }
}
// next class
public class Sb_ArOrder19 {
    public static void run() {
        Boolean b = true;
        if (b - 1 == 0) {}
    }
}
// next class
public class Sb_ArOrder20 {
    public static void run() {
        String s = 'a';
        Boolean b = true;
        b +=
        s - 1;
    }
}
// next class
public class Sb_ArOrder21 {
    public static void run() {
        Boolean b = true;
        zzz += b - 1;
    }
}
// next class
public class Sb_ArOrder22 {
    public static void run() {
        Integer i = 1;
        i +=
        zzz;
    }
}
// next class
public class Sb_ArOrder23 {
    public static void run() {
        Boolean b = true;
        Object r = b - 1 == null;
    }
}
// next class
public class Sb_ArOrder24 {
    public static void run() {
        Boolean b = true;
        Object r = (String) (b
        - 1);
    }
}
// next class
public class Sb_ArOrder25 {
    public static void run() {
        Date dt = Date.today();
        Integer r = dt
        + 1;
    }
}
// next class
public class Sb_ArOrder26 {
    public static void run() {
        Boolean b = true;
        Date dt = Date.today();
        Object r = (dt + 1)
        - b;
    }
}
// next class
public class Sb_ArOrderAssignType {
    public static void run() {
        Integer i = 1;
        i
        +=
        1.5;
    }
}
// next class
public class Sb_ArOrderAssignText {
    public static void run() {
        Integer i = 1;
        String s = 'a';
        i
        +=
        s;
    }
}
// next class
public class Sb_ArOrderReturn {
    public static void run() {
        return;
    }
    public static Integer f() {
        return true
        + 1;
    }
}
// next class
public class Sb_ArOrderFinal {
    public static void run() {
        final Integer k = 1;
        k += true;
    }
}
// next class
public class Sb_ArOrderFinalInc {
    public static void run() {
        final Boolean k = true;
        k++;
    }
}
// next class
public class Sb_ArOrderReadOnly {
    public static void run() {
        new Account().IsDeleted++;
    }
}
