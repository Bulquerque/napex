// A value of a wider type that a call, a field or an element gives, returned as it is.
public class Sb_Rn_00 {
    public String run(Map<String,Object> m) {
        return m.get('a');
    }
}
// next class
public class Sb_Rn_01 {
    public String run(List<Object> l) {
        return l[0];
    }
}
// next class
public class Sb_Rn_02 {
    public String run(List<Object> l) {
        return l.get(0);
    }
}
// next class
public class Sb_Rn_03 {
    public Account run(Map<String,SObject> m) {
        return m.get('a');
    }
}
// next class
public class Sb_Rn_04 {
    public Account run(List<SObject> l) {
        return l[0];
    }
}
// next class
public class Sb_Rn_05 {
    public Integer run(Account a) {
        return a.get('NumberOfEmployees');
    }
}
// next class
public class Sb_Rn_06 {
    Object held() { return 1; }
    public String run() { return held(); }
}
// next class
public class Sb_Rn_07 {
    SObject held() { return null; }
    public Account run() { return held(); }
}
// next class
public class Sb_Rn_08 {
    Integer held() { return 1; }
    public String run() { return held(); }
}
// next class
public class Sb_Rn_09 {
    Object held;
    public String run() { return held; }
}
// next class
public class Sb_Rn_10 {
    Object held;
    public String run() { return this.held; }
}
// next class
public class Sb_Rn_11 {
    public String run() {
        return String.valueOf(1).length();
    }
}
// next class
public class Sb_Rn_12 {
    public Integer run() {
        return 'a'.toUpperCase();
    }
}
// next class
public class Sb_Rn_13 {
    public String run(Account a) {
        return a.NumberOfEmployees;
    }
}
// next class
public class Sb_Rn_14 {
    public Integer run(Account a) {
        return a.Name;
    }
}
// next class
public class Sb_Rn_15 {
    public String run() {
        return System.now();
    }
}
// next class
public class Sb_Rn_16 {
    public Integer run() {
        return Math.round(1.5);
    }
}
// next class
public class Sb_Rn_17 {
    public Integer run() {
        return Math.pow(2, 2);
    }
}
