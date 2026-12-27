// Which of two problems a class reports when one of them is in the first value of a field.
public class Sb_ValueBeforeReserved {
    Integer a = 'one';
    Integer inner;
}
// next class
public class Sb_ReservedBeforeValue {
    Integer inner;
    Integer a = 'one';
}
// next class
public class Sb_ParamReservedBeforeValue {
    void run(Integer outer) {}
    Integer a = 'one';
}
// next class
public class Sb_LocalReservedBeforeValue {
    void run() {
        Integer inner = 1;
    }
    Integer a = 'one';
}
// next class
public class Sb_InitBlockReserved {
    {
        Integer inner = 1;
    }
    Integer a = 'one';
}
// next class
public class Sb_StaticAfterInstance {
    Integer a = 'one';
    static Boolean b = 2;
}
// next class
public class Sb_InstanceAfterStatic {
    static Boolean b = 2;
    Integer a = 'one';
}
// next class
public class Sb_ConstructorFirst {
    Sb_ConstructorFirst() {
        Boolean b = 2;
    }
    Integer a = 'one';
}
// next class
public class Sb_GetterFirst {
    public Integer p {
        get {
            Boolean b = 2;
            return 1;
        }
    }
    Integer a = 'one';
}
// next class
public class Sb_StaticBlockFirst {
    static {
        Boolean b = 2;
    }
    Integer a = 'one';
}
// next class
public class Sb_InnerMethodFirst {
    class Nested {
        void run() {
            Boolean b = 2;
        }
    }
    Integer a = 'one';
}
// next class
public class Sb_InnerFieldLast {
    void run() {
        Boolean b = 2;
    }
    class Nested {
        Integer a = 'one';
    }
}
// next class
public class Sb_InnerFieldFirst {
    class Nested {
        Boolean b = 2;
    }
    Integer a = 'one';
}
// next class
public class Sb_MissingMethod {
    Integer a = 'one';
    interface Task {
        void run();
    }
    class Nested implements Task {
    }
}
// next class
public class Sb_BadTypeFirst {
    void run(Nowhere n) {}
    Integer a = 'one';
}
// next class
public class Sb_UnknownNameInValue {
    void run() {
        Boolean b = 2;
    }
    Integer a = missing;
}
// next class
public class Sb_UnknownCallInValue {
    void run() {
        Boolean b = 2;
    }
    Integer a = missing();
}
// next class
public class Sb_QueryValueAfterMethod {
    void run() {
        Boolean b = 2;
    }
    String a = [SELECT Id FROM Account LIMIT 1];
}
