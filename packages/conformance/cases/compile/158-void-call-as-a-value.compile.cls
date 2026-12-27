// A call that returns nothing held as a value.
public class Sb_LocalVoid {
    void run() {
        String a = System.debug('x');
    }
}
// next class
public class Sb_AssignVoid {
    void run() {
        Object a;
        a = System.debug('x');
    }
}
// next class
public class Sb_ObjectVoid {
    void run() {
        Object a = System.debug('x');
    }
}
// next class
public class Sb_OwnVoid {
    void done() {}
    void run() {
        Integer a = done();
    }
}
// next class
public class Sb_ListVoid {
    void run() {
        List<Integer> l = new List<Integer>();
        l = l.sort();
    }
}
