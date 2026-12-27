// Which parameters of another type argument a method takes, alone and beside an overload.
public class Sb_Ov01 {
    static void f(List<Long> p) {}
    static void run() {
        List<Integer> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov02 {
    static void f(List<Decimal> p) {}
    static void run() {
        List<Integer> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov03 {
    static void f(List<Id> p) {}
    static void run() {
        List<String> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov04 {
    static void f(List<String> p) {}
    static void run() {
        List<Id> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov05 {
    static void f(Map<Object, Object> p) {}
    static void run() {
        Map<String, Object> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov06 {
    static void f(Map<Object, Object> p) {}
    static void run() {
        Map<String, String> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov07 {
    static void f(Map<String, Object> p) {}
    static void run() {
        Map<String, String> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov08 {
    static void f(Map<Id, String> p) {}
    static void run() {
        Map<String, String> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov09 {
    static void f(Map<String, Id> p) {}
    static void run() {
        Map<String, String> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov10 {
    static void f(Set<Object> p) {}
    static void run() {
        Set<String> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov11 {
    static void f(Set<Id> p) {}
    static void run() {
        Set<String> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov12 {
    static void f(Iterable<Integer> p) {}
    static void run() {
        List<String> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov13 {
    static void f(Iterable<Object> p) {}
    static void run() {
        List<String> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov14 {
    static void f(Iterable<Id> p) {}
    static void run() {
        List<String> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov15 {
    static void f(Iterable<Long> p) {}
    static void run() {
        Set<Integer> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov16 {
    static void f(Iterable<String> p) {}
    static void run() {
        Set<Integer> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov17 {
    static void f(List<Long> p) {}
    static void f(List<Object> p) {}
    static void run() {
        List<Integer> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov18 {
    static void f(List<Long> p) {}
    static void f(List<Decimal> p) {}
    static void run() {
        List<Integer> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov19 {
    static void f(List<Long> p) {}
    static void f(Object p) {}
    static void run() {
        List<Integer> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov20 {
    static void f(List<Id> p) {}
    static void f(List<Object> p) {}
    static void run() {
        List<String> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov21 {
    static void f(List<Id> p) {}
    static void f(Object p) {}
    static void run() {
        List<String> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov22 {
    static void f(Map<Object, Object> p) {}
    static void f(Object p) {}
    static void run() {
        Map<String, Object> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov23 {
    static void f(Set<Object> p) {}
    static void f(Object p) {}
    static void run() {
        Set<String> x = null;
        f(x);
    }
}
// next class
public class Sb_Ov24 {
    static void f(Iterable<Integer> p) {}
    static void f(Object p) {}
    static void run() {
        List<String> x = null;
        f(x);
    }
}
