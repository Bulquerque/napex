// more places and spellings of a reserved name, and an older version
public class Sb_Bare_select {
    static void run() {
        Integer select;
    }
}
// next class
public class Sb_Init_select {
    Integer select = 1;
}
// next class
public class Sb_Bare_break {
    static void run() {
        Integer break;
    }
}
// next class
public class Sb_Init_break {
    Integer break = 1;
}
// next class
public class Sb_Bare_false {
    static void run() {
        Integer false;
    }
}
// next class
public class Sb_Init_false {
    Integer false = 1;
}
// next class
public class Sb_Bare_for {
    static void run() {
        Integer for;
    }
}
// next class
public class Sb_Init_for {
    Integer for = 1;
}
// next class
public class Sb_Bare_and {
    static void run() {
        Integer and;
    }
}
// next class
public class Sb_Init_and {
    Integer and = 1;
}
// next class
public class Sb_Bare_in {
    static void run() {
        Integer in;
    }
}
// next class
public class Sb_Init_in {
    Integer in = 1;
}
// next class
public class Sb_Bare_instanceof {
    static void run() {
        Integer instanceof;
    }
}
// next class
public class Sb_Init_instanceof {
    Integer instanceof = 1;
}
// next class
public class Sb_Bare_abstract {
    static void run() {
        Integer abstract;
    }
}
// next class
public class Sb_Init_abstract {
    Integer abstract = 1;
}
// next class
public class Sb_Return_select {
    public Integer select() { return 1; }
}
// next class
public class Sb_Second_select {
    static void run(Integer a, Integer select) {}
}
// next class
public class Sb_Ctor_select {
    Sb_Ctor_select(Integer select) {}
}
// next class
public class Sb_Interface_select {
    public interface select {}
}
// next class
public class Sb_Enum_select {
    public enum select { A }
}
// next class
public class Sb_Constant_select {
    public enum Colour {
        select
    }
}
// next class
public class Sb_Property_select {
    public Integer select { get; set; }
}
// next class
public class Sb_Generic_select {
    List<Integer> select;
}
// next class
public class Sb_Array_select {
    static void run() {
        Integer[] select = new List<Integer>();
    }
}
// next class
public class Sb_Loop_select {
    static void run() {
        for (Integer select = 0; ; ) {}
    }
}
// next class
public class Sb_Each_select {
    static void run() {
        for (Integer select : new List<Integer>()) {}
    }
}
// next class
public class Sb_Catch_select {
    static void run() {
        try {} catch (Exception select) {}
    }
}
// next class
public class Sb_AfterType_select {
    static void run() {
        String s = 1;
        Integer select = 1;
    }
}
// next class
public class Sb_Return_break {
    public Integer break() { return 1; }
}
// next class
public class Sb_Second_break {
    static void run(Integer a, Integer break) {}
}
// next class
public class Sb_Ctor_break {
    Sb_Ctor_break(Integer break) {}
}
// next class
public class Sb_Interface_break {
    public interface break {}
}
// next class
public class Sb_Enum_break {
    public enum break { A }
}
// next class
public class Sb_Constant_break {
    public enum Colour {
        break
    }
}
// next class
public class Sb_Property_break {
    public Integer break { get; set; }
}
// next class
public class Sb_Generic_break {
    List<Integer> break;
}
// next class
public class Sb_Array_break {
    static void run() {
        Integer[] break = new List<Integer>();
    }
}
// next class
public class Sb_Loop_break {
    static void run() {
        for (Integer break = 0; ; ) {}
    }
}
// next class
public class Sb_Each_break {
    static void run() {
        for (Integer break : new List<Integer>()) {}
    }
}
// next class
public class Sb_Catch_break {
    static void run() {
        try {} catch (Exception break) {}
    }
}
// next class
public class Sb_AfterType_break {
    static void run() {
        String s = 1;
        Integer break = 1;
    }
}
// next class
public class Sb_UpperSelect {
    Integer SELECT;
}
// next class
public class Sb_MixedBreak {
    static void run() {
        Integer Break = 1;
    }
}
// next class
public class Sb_SelectAfterReserved {
    Integer inner;
    Integer select;
}
// next class
public class Sb_TwoMembers {
    static void run(Integer outer) {}
    void inner(Integer object) {}
}
// next class
public class Sb_ParamAndType {
    static void first() {
        String s = 1;
    }
    static void run(Integer outer) {}
}
// next class
// apiVersion: 30.0
public class Sb_OldInner {
    Integer inner;
}
// next class
// apiVersion: 30.0
public class Sb_OldSelect {
    Integer select;
}
// next class
// apiVersion: 30.0
public class Sb_OldBreak {
    Integer break;
}
// next class
public class select {}
// next class
public class break {}
// next class
public class bulk {}
