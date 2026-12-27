// Collections given where an element is an Iterable.
public class Sb_AwIter001 {
    static void run() {
        new List<Iterable<Integer>>().add(new List<Integer>());
    }
}
// next class
public class Sb_AwIter002 {
    static void run() {
        new List<Iterable<Integer>>().add(new List<String>());
    }
}
// next class
public class Sb_AwIter003 {
    static void run() {
        new List<Iterable<Integer>>().add(new Set<Integer>());
    }
}
// next class
public class Sb_AwIter004 {
    static void run() {
        new List<Iterable<Integer>>().add(new Set<String>());
    }
}
// next class
public class Sb_AwIter005 {
    static void run() {
        new List<Iterable<Integer>>().add(new Map<String, Integer>());
    }
}
// next class
public class Sb_AwIter006 {
    static void run() {
        Object o = 1;
        new List<Iterable<Integer>>().add(o);
    }
}
// next class
public class Sb_AwIter007 {
    static void run() {
        Integer i = 1;
        new List<Iterable<Integer>>().add(i);
    }
}
// next class
public class Sb_AwIter008 {
    static void run() {
        new List<Iterable<Integer>>().add(null);
    }
}
// next class
public class Sb_AwIter009 {
    static void run() {
        new List<Iterable<Integer>>().add(0, new List<String>());
    }
}
// next class
public class Sb_AwIter010 {
    static void run() {
        new List<Iterable<Integer>>().set(0, new List<String>());
    }
}
// next class
public class Sb_AwIter011 {
    static void run() {
        new List<Iterable<Integer>>().contains(new List<String>());
    }
}
// next class
public class Sb_AwIter012 {
    static void run() {
        new Set<Iterable<Integer>>().add(new List<String>());
    }
}
// next class
public class Sb_AwIter013 {
    static void run() {
        new Map<String, Iterable<Integer>>().put('a', new List<String>());
    }
}
// next class
public class Sb_AwIter014 {
    static void run() {
        new Map<Iterable<Integer>, Integer>().get(new List<String>());
    }
}
// next class
public class Sb_AwIter015 {
    static void run() {
        new List<Iterable<Integer>>().add(0, new Set<String>());
    }
}
// next class
public class Sb_AwIter016 {
    static void run() {
        new List<Iterable<Integer>>().set(0, new Set<String>());
    }
}
// next class
public class Sb_AwIter017 {
    static void run() {
        new List<Iterable<Integer>>().contains(new Set<String>());
    }
}
// next class
public class Sb_AwIter018 {
    static void run() {
        new Set<Iterable<Integer>>().add(new Set<String>());
    }
}
// next class
public class Sb_AwIter019 {
    static void run() {
        new Map<String, Iterable<Integer>>().put('a', new Set<String>());
    }
}
// next class
public class Sb_AwIter020 {
    static void run() {
        new Map<Iterable<Integer>, Integer>().get(new Set<String>());
    }
}
// next class
public class Sb_AwIter021 {
    static void run() {
        new List<Iterable<Integer>>().addAll(new List<List<Integer>>());
    }
}
// next class
public class Sb_AwIter022 {
    static void run() {
        new List<Iterable<Integer>>().addAll(new List<List<String>>());
    }
}
// next class
public class Sb_AwIter023 {
    static void run() {
        new List<Iterable<Integer>>().addAll(new List<Set<String>>());
    }
}
// next class
public class Sb_AwIter024 {
    static void run() {
        new List<Iterable<Object>>().add(new List<String>());
    }
}
// next class
public class Sb_AwIter025 {
    static void run() {
        new List<Iterable<SObject>>().add(new List<Account>());
    }
}
// next class
public class Sb_AwIter026 {
    static void run() {
        new List<Iterable<Account>>().add(new List<SObject>());
    }
}
// next class
public class Sb_AwIter027 {
    static void run() {
        new List<Iterable<Id>>().add(new List<String>());
    }
}
// next class
public class Sb_AwIter028 {
    static void run() {
        new List<Iterable<Long>>().add(new List<Integer>());
    }
}
