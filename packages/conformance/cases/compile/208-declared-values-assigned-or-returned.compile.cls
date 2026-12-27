// A declared value of a type the variable or the method does not take.
public class Sb_Rd_00 {
    public void run(Object v) {
        String x = v;
    }
}
// next class
public class Sb_Rd_01 {
    public void run(Object v) {
        Integer x = v;
    }
}
// next class
public class Sb_Rd_02 {
    public void run(Object v) {
        Account x = v;
    }
}
// next class
public class Sb_Rd_03 {
    public void run(Object v) {
        List<String> x = v;
    }
}
// next class
public class Sb_Rd_04 {
    public void run(Object v) {
        Set<String> x = v;
    }
}
// next class
public class Sb_Rd_05 {
    public void run(Object v) {
        Map<String,String> x = v;
    }
}
// next class
public class Sb_Rd_06 {
    public void run(Object v) {
        LoggingLevel x = v;
    }
}
// next class
public class Sb_Rd_07 {
    public void run(Object v) {
        SObject x = v;
    }
}
// next class
public class Sb_Rd_08 {
    public void run(Object v) {
        Id x = v;
    }
}
// next class
public class Sb_Rd_09 {
    public void run(Object v) {
        Exception x = v;
    }
}
// next class
public class Sb_Rd_10 {
    public void run(Account v) {
        Contact x = v;
    }
}
// next class
public class Sb_Rd_11 {
    public void run(Account v) {
        String x = v;
    }
}
// next class
public class Sb_Rd_12 {
    public void run(Account v) {
        List<Account> x = v;
    }
}
// next class
public class Sb_Rd_13 {
    public void run(List<SObject> v) {
        Account x = v;
    }
}
// next class
public class Sb_Rd_14 {
    public void run(List<Account> v) {
        Account x = v;
    }
}
// next class
public class Sb_Rd_15 {
    public void run(Map<Id,SObject> v) {
        Account x = v;
    }
}
// next class
public class Sb_Rd_16 {
    public interface Shape {}
    public interface Solid {}
    public class Box {}
    public class Ball {}
    public virtual class Open {}
    enum Colour { RED }
    public void run(Object v) {
        Box x = v;
    }
}
// next class
public class Sb_Rd_17 {
    public interface Shape {}
    public interface Solid {}
    public class Box {}
    public class Ball {}
    public virtual class Open {}
    enum Colour { RED }
    public void run(Object v) {
        Shape x = v;
    }
}
// next class
public class Sb_Rd_18 {
    public interface Shape {}
    public interface Solid {}
    public class Box {}
    public class Ball {}
    public virtual class Open {}
    enum Colour { RED }
    public void run(Object v) {
        Colour x = v;
    }
}
// next class
public class Sb_Rd_19 {
    public interface Shape {}
    public interface Solid {}
    public class Box {}
    public class Ball {}
    public virtual class Open {}
    enum Colour { RED }
    public void run(Shape v) {
        Box x = v;
    }
}
// next class
public class Sb_Rd_20 {
    public interface Shape {}
    public interface Solid {}
    public class Box {}
    public class Ball {}
    public virtual class Open {}
    enum Colour { RED }
    public void run(Box v) {
        Shape x = v;
    }
}
// next class
public class Sb_Rd_21 {
    public interface Shape {}
    public interface Solid {}
    public class Box {}
    public class Ball {}
    public virtual class Open {}
    enum Colour { RED }
    public void run(Shape v) {
        Solid x = v;
    }
}
// next class
public class Sb_Rd_22 {
    public interface Shape {}
    public interface Solid {}
    public class Box {}
    public class Ball {}
    public virtual class Open {}
    enum Colour { RED }
    public void run(Open v) {
        Shape x = v;
    }
}
// next class
public class Sb_Rd_23 {
    public interface Shape {}
    public interface Solid {}
    public class Box {}
    public class Ball {}
    public virtual class Open {}
    enum Colour { RED }
    public void run(Box v) {
        Account x = v;
    }
}
// next class
public class Sb_Rd_24 {
    public interface Shape {}
    public interface Solid {}
    public class Box {}
    public class Ball {}
    public virtual class Open {}
    enum Colour { RED }
    public void run(Box v) {
        Ball x = v;
    }
}
// next class
public class Sb_Rd_25 {
    Object held() { return 1; }
    public void run() {
        String x = held();
    }
}
// next class
public class Sb_Rd_26 {
    SObject held() { return null; }
    public void run() {
        Account x = held();
    }
}
// next class
public class Sb_Rd_27 {
    public interface Shape {}
    public interface Solid {}
    public class Box {}
    public class Ball {}
    public virtual class Open {}
    enum Colour { RED }
    Shape held() { return null; }
    public void run() {
        Box x = held();
    }
}
// next class
public class Sb_Rd_28 {
    public interface Shape {}
    public interface Solid {}
    public class Box {}
    public class Ball {}
    public virtual class Open {}
    enum Colour { RED }
    public Shape run(Open v) { return v; }
}
// next class
public class Sb_Rd_29 {
    public interface Shape {}
    public interface Solid {}
    public class Box {}
    public class Ball {}
    public virtual class Open {}
    enum Colour { RED }
    public Box run(Object v) { return v; }
}
// next class
public class Sb_Rd_30 {
    public interface Shape {}
    public interface Solid {}
    public class Box {}
    public class Ball {}
    public virtual class Open {}
    enum Colour { RED }
    public Shape run(Object v) { return v; }
}
// next class
public class Sb_Rd_31 {
    public interface Shape {}
    public interface Solid {}
    public class Box {}
    public class Ball {}
    public virtual class Open {}
    enum Colour { RED }
    public Colour run(Object v) { return v; }
}
// next class
public class Sb_Rd_32 {
    public SObject run(Object v) { return v; }
}
// next class
public class Sb_Rd_33 {
    Integer x;
    {
        return 1;
    }
}
// next class
public class Sb_Rd_34 {
    public interface Shape {}
    public interface Solid extends Shape {}
    public virtual class Box implements Solid {}
    public class Big extends Box {}
    public Shape run(Big v) { return v; }
    public Shape other(Solid v) { return v; }
}
// next class
public class Sb_Rd_35 {
    public void run() {
        LoggingLevel x = 'WARN';
    }
}
