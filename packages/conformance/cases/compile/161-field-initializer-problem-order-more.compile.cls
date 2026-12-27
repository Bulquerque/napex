// More pairs of problems: static values, accessors, inner classes and declarations against the first value of a field.
public class Sb_StaticValueAfterMethod {
    void run() {
        Boolean b = 2;
    }
    static Integer a = 'one';
}
// next class
public class Sb_StaticBlockAfterMethod {
    void run() {
        Boolean b = 2;
    }
    static {
        Integer a = 'one';
    }
}
// next class
public class Sb_GetterAfterValue {
    Integer a = 'one';
    public Integer p {
        get {
            Boolean b = 2;
            return 1;
        }
    }
}
// next class
public class Sb_GetterAfterMethod {
    void run() {
        Integer i = 'one';
    }
    public Integer p {
        get {
            Boolean b = 2;
            return 1;
        }
    }
}
// next class
public class Sb_InnerBeforeReservedField {
    class Nested {
        Boolean b = 2;
    }
    Integer inner;
}
// next class
public class Sb_ReservedFieldBeforeInner {
    Integer inner;
    class Nested {
        Boolean b = 2;
    }
}
// next class
public class Sb_TwoInners {
    class First {
        void run() {
            Boolean b = 2;
        }
    }
    class Second {
        Integer a = 'one';
    }
}
// next class
public class Sb_MissingMethodInner {
    interface Task {
        void run();
    }
    class First {
        Integer a = 'one';
    }
    class Second implements Task {
    }
}
// next class
public class Sb_OverrideAfterValue {
    virtual class Parent {
        public virtual void run() {}
    }
    class Child extends Parent {
        Integer a = 'one';
        public void run() {}
    }
}
// next class
public class Sb_ReservedStaticAfterMethod {
    void run() {
        Boolean b = 2;
    }
    static Integer inner;
}
