// the other places a name is declared, the spelling echoed, and which of two problems is reported
public class Inner {}
// next class
public class outer {}
// next class
public class Exception {}
// next class
public class Sb_UpperField {
    Integer INNER;
}
// next class
public class Sb_MixedVariable {
    static void run() {
        Integer OuTeR = 1;
    }
}
// next class
public class Sb_Interface {
    public interface inner {}
}
// next class
public class Sb_Enum {
    public enum outer { A }
}
// next class
public class Sb_Constant {
    public enum Colour {
        inner
    }
}
// next class
public class Sb_Property {
    public Integer inner { get; set; }
}
// next class
public class Sb_StaticField {
    static final Integer inner = 1;
}
// next class
public class Sb_SecondDeclarator {
    Integer a,
        inner;
}
// next class
public class Sb_SecondVariable {
    static void run() {
        Integer a = 1,
            outer = 2;
    }
}
// next class
public class Sb_ForVariable {
    static void run() {
        for (Integer inner = 0; inner < 1; inner++) {}
    }
}
// next class
public class Sb_ForEachVariable {
    static void run() {
        for (Integer outer : new List<Integer>()) {}
    }
}
// next class
public class Sb_CatchVariable {
    static void run() {
        try {} catch (Exception inner) {}
    }
}
// next class
public class Sb_WhenVariable {
    static void run(SObject s) {
        switch on s {
            when Account inner {}
        }
    }
}
// next class
public class Sb_CtorParameter {
    Sb_CtorParameter(Integer inner) {}
}
// next class
public class Sb_InnerParameter {
    class In1 {
        void run(Integer outer) {}
    }
}
// next class
public class Sb_BlockVariable {
    static {
        Integer inner = 1;
    }
}
// next class
public class Sb_GetterVariable {
    Integer x {
        get {
            Integer inner = 1;
            return inner;
        }
    }
}
// next class
public class Sb_DeadVariable {
    static void run() {
        if (false) {
            Integer inner = 1;
        }
    }
}
// next class
public class Sb_AfterTypeError {
    static void run() {
        String s = 1;
        Integer inner = 1;
    }
}
// next class
public class Sb_BeforeTypeError {
    static void run() {
        Integer inner = 1;
        String s = 1;
    }
}
// next class
public class Sb_FieldAfterMethodError {
    static void run() {
        String s = 1;
    }
    Integer inner;
}
// next class
public class Sb_TwoNames {
    static void run(Integer outer) {}
    Integer inner;
}
// next class
public class Sb_InterfaceMethodParam {
    public interface I {
        void run(Integer inner);
    }
}
