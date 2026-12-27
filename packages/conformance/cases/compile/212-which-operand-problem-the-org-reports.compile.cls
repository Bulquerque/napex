// Which problem and line the org reports when both operands are wrong, when wrong operands nest, and beside other problems.
public class Sb_OpBothWrong {
    public static void run() {
        Boolean b = 1
        &&
        'a';
    }
}
// next class
public class Sb_OpBothWrongOr {
    public static void run() {
        Boolean b = null
        ||
        1;
    }
}
// next class
public class Sb_OpLeftWrongLines {
    public static void run() {
        Boolean b = 1
        &&
        true;
    }
}
// next class
public class Sb_OpRightWrongLines {
    public static void run() {
        Boolean b = true
        &&
        1;
    }
}
// next class
public class Sb_OpNotLines {
    public static void run() {
        Boolean b = !
        1;
    }
}
// next class
public class Sb_OpNotInAnd {
    public static void run() {
        Boolean b = true &&
        (!
        1);
    }
}
// next class
public class Sb_OpAndInNot {
    public static void run() {
        Boolean b = !
        (1
        && true);
    }
}
// next class
public class Sb_OpNotNot {
    public static void run() {
        Boolean b = !
        !1;
    }
}
// next class
public class Sb_OpLeftAndRightNot {
    public static void run() {
        Boolean b = (1
        && true) ||
        !2;
    }
}
// next class
public class Sb_OpLeftNotRightAnd {
    public static void run() {
        Boolean b = !2 ||
        (1
        && true);
    }
}
// next class
public class Sb_OpTwoInner {
    public static void run() {
        Boolean b = (1 && 2)
        &&
        (3 || 4);
    }
}
// next class
public class Sb_OpWrongAroundWrong {
    public static void run() {
        Boolean b = 1 &&
        (!2);
    }
}
// next class
public class Sb_OpWrongAfterWrong {
    public static void run() {
        Boolean b = (!2) &&
        1;
    }
}
// next class
public class Sb_OpChainOfAnd {
    public static void run() {
        Boolean b = true && 1
        && 'a';
    }
}
// next class
public class Sb_OpUnknownRight {
    public static void run() {
        Boolean b = 1 &&
        zzz;
    }
}
// next class
public class Sb_OpUnknownLeft {
    public static void run() {
        Boolean b = zzz &&
        1;
    }
}
// next class
public class Sb_OpUnknownBefore {
    public static void run() {
        Boolean x = zzz;
        Boolean b = !1;
    }
}
// next class
public class Sb_OpUnknownAfter {
    public static void run() {
        Boolean b = !1;
        Boolean x = zzz;
    }
}
// next class
public class Sb_OpIfAnd {
    public static void run() {
        if (1
        && true) {}
    }
}
// next class
public class Sb_OpIfNot {
    public static void run() {
        if (!1) {}
    }
}
// next class
public class Sb_OpWhileOr {
    public static void run() {
        while (1 || true) {}
    }
}
// next class
public class Sb_OpTernaryNot {
    public static void run() {
        Integer i = (!1)
        ? 1 : 2;
    }
}
// next class
public class Sb_OpNotEquals {
    public static void run() {
        Boolean b = !1
        == true;
    }
}
// next class
public class Sb_OpAssignedToInteger {
    public static void run() {
        Integer i = true && 1;
    }
}
// next class
public class Sb_OpNotAssignedToInteger {
    public static void run() {
        Integer i = !1;
    }
}
// next class
public class Sb_OpAndAssignedToInteger {
    public static void run() {
        Integer i = true && false;
    }
}
// next class
public class Sb_OpCallArgument {
    public static void run() {
        System.assert(
        !1);
    }
}
