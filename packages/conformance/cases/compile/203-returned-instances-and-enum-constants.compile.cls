// A returned instance or enum constant of a type the method does not return.
public class Sb_Rc_00 {
    public String run() {
        return LoggingLevel.WARN;
    }
}
// next class
public class Sb_Rc_01 {
    public LoggingLevel run() {
        return 'WARN';
    }
}
// next class
public class Sb_Rc_02 {
    public Integer run() {
        return LoggingLevel.WARN;
    }
}
// next class
public class Sb_Rc_03 {
    public TriggerOperation run() {
        return LoggingLevel.WARN;
    }
}
// next class
public class Sb_Rc_04 {
    enum Colour { RED }
    public String run() { return Colour.RED; }
}
// next class
public class Sb_Rc_05 {
    enum Colour { RED }
    public Colour run() { return 'RED'; }
}
// next class
public class Sb_Rc_06 {
    enum Colour { RED }
    enum Shade { DARK }
    public Colour run() { return Shade.DARK; }
}
// next class
public class Sb_Rc_07 {
    public virtual class Base {}
    public class Sub extends Base {}
    public Sub run(Base v) { return v; }
}
// next class
public class Sb_Rc_08 {
    public class A {}
    public class B {}
    public B run() { return new A(); }
}
// next class
public class Sb_Rc_09 {
    public interface Shape {}
    public class Box implements Shape {}
    public Box run(Shape v) { return v; }
}
// next class
public class Sb_Rc_10 {
    public interface Shape {}
    public class Box {}
    public Shape run() { return new Box(); }
}
// next class
public class Sb_Rc_11 {
    public interface Shape {}
    public interface Solid {}
    public Solid run(Shape v) { return v; }
}
// next class
public class Sb_Rc_12 {
    public class Box {}
    public String run() { return new Box(); }
}
// next class
public class Sb_Rc_13 {
    public class Box {}
    public Box run() { return 'a'; }
}
// next class
public class Sb_Rc_14 {
    public class Box {}
    public Account run() { return new Box(); }
}
// next class
public class Sb_Rc_15 {
    public Sb_Rc_15 run() { return 1; }
}
// next class
public class Sb_Rc_16 {
    public String run() { return this; }
}
// next class
public class Sb_Rc_17 {
    public String run() {
        return new CalloutException('a');
    }
}
// next class
public class Sb_Rc_18 {
    public Exception run() {
        return 'a';
    }
}
