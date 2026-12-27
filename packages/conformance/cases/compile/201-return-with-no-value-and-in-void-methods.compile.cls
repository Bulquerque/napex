// A return with no value, a value in a void method or a constructor, and a void call returned.
public class Sb_Rv_00 {
    public String run() {
        return;
    }
}
// next class
public class Sb_Rv_01 {
    public Object run() {
        return;
    }
}
// next class
public class Sb_Rv_02 {
    public Account run() {
        return;
    }
}
// next class
public class Sb_Rv_03 {
    public void run() {
        return 1;
    }
}
// next class
public class Sb_Rv_04 {
    public void run() {
        return null;
    }
}
// next class
public class Sb_Rv_05 {
    public void run() {
        return 'a';
    }
}
// next class
public class Sb_Rv_06 {
    void done() {}
    public String run() {
        return done();
    }
}
// next class
public class Sb_Rv_07 {
    void done() {}
    public Object run() {
        return done();
    }
}
// next class
public class Sb_Rv_08 {
    void done() {}
    public void run() {
        return done();
    }
}
// next class
public class Sb_Rv_09 {
    public String run() {
        return System.debug('x');
    }
}
// next class
public class Sb_Rv_10 {
    public Sb_Rv_10() {
        return 1;
    }
}
// next class
public class Sb_Rv_11 {
    public Sb_Rv_11() {
        return null;
    }
}
// next class
public class Sb_Rv_12 {
    static Integer x;
    static {
        return 1;
    }
}
// next class
public class Sb_Rv_13 {
    public Integer p {
        get;
        set {
            return 1;
        }
    }
}
