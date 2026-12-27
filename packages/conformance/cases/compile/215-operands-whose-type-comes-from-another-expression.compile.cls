// Operands whose type comes through ??, an assignment, a ternary, arithmetic or a collection of Object.
public class Sb_FromCoalesceObject {
    public static void run() {
        Object o; Boolean b = true && (o ?? false);
    }
}
// next class
public class Sb_FromCoalesceNullFirst {
    public static void run() {
        Boolean b = !(null ?? true);
    }
}
// next class
public class Sb_FromAssignToObject {
    public static void run() {
        Object o; Boolean b = !(o = true);
    }
}
// next class
public class Sb_FromAssignToInteger {
    public static void run() {
        Integer i; Boolean b = !(i = 1);
    }
}
// next class
public class Sb_FromTernaryIntegers {
    public static void run() {
        Boolean x = true; Boolean b = !(x ? 1 : 2);
    }
}
// next class
public class Sb_FromIncrement {
    public static void run() {
        Integer i = 0; Boolean b = !i++;
    }
}
// next class
public class Sb_FromNegated {
    public static void run() {
        Boolean b = !-1;
    }
}
// next class
public class Sb_FromSum {
    public static void run() {
        Boolean b = !(1 + 1);
    }
}
// next class
public class Sb_FromConcatenation {
    public static void run() {
        Boolean b = true && ('a' + true);
    }
}
// next class
public class Sb_FromComparison {
    public static void run() {
        Boolean b = !(1 < 2) && true;
    }
}
// next class
public class Sb_FromListObject {
    public static void run() {
        List<Object> l = new List<Object>{ true }; Boolean b = !l[0];
    }
}
// next class
public class Sb_FromMapObject {
    public static void run() {
        Map<String, Object> m = new Map<String, Object>(); Boolean b = true && m.get('a');
    }
}
// next class
public class Sb_FromUntyped {
    public static void run() {
        Boolean b = !JSON.deserializeUntyped('true');
    }
}
