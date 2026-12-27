// A returned value of one simple type where the method returns another.
public class Sb_Rs_00 {
    public String run() {
        return 1;
    }
}
// next class
public class Sb_Rs_01 {
    public Integer run() {
        return 'a';
    }
}
// next class
public class Sb_Rs_02 {
    public Boolean run() {
        return 1;
    }
}
// next class
public class Sb_Rs_03 {
    public Integer run() {
        return 1.5;
    }
}
// next class
public class Sb_Rs_04 {
    public Long run() {
        return 1.5;
    }
}
// next class
public class Sb_Rs_05 {
    public Integer run() {
        return 1L;
    }
}
// next class
public class Sb_Rs_06 {
    public Blob run() {
        return 'a';
    }
}
// next class
public class Sb_Rs_07 {
    public Date run(Datetime v) {
        return v;
    }
}
// next class
public class Sb_Rs_08 {
    public Boolean run(Id v) {
        return v;
    }
}
// next class
public class Sb_Rs_09 {
    public String run(Object v) {
        return v;
    }
}
// next class
public class Sb_Rs_10 {
    public Integer run(Object v) {
        return v;
    }
}
// next class
public class Sb_Rs_11 {
    public Account run(Object v) {
        return v;
    }
}
// next class
public class Sb_Rs_12 {
    public List<String> run(Object v) {
        return v;
    }
}
// next class
public class Sb_Rs_13 {
    public Integer run(Decimal v) {
        return v;
    }
}
// next class
public class Sb_Rs_14 {
    public String run() {
        return true ? 1 : 2;
    }
}
// next class
public class Sb_Rs_15 {
    public String run() {
        return true ? 1 : null;
    }
}
// next class
public class Sb_Rs_16 {
    public Integer run() {
        return true ? 'a' : 'b';
    }
}
// next class
public class Sb_Rs_17 {
    public String run() {
        return 1 + 1;
    }
}
// next class
public class Sb_Rs_18 {
    public Integer run() {
        return 'a' + 1;
    }
}
// next class
public class Sb_Rs_19 {
    public String run() {
        return new Account();
    }
}
// next class
public class Sb_Rs_20 {
    public Integer run() {
        return new List<Integer>();
    }
}
// next class
public class Sb_Rs_21 {
    public String run() {
        for (Integer i = 0; i < 1; i++) {
            if (i == 0) { return i; }
        }
        return null;
    }
}
// next class
public class Sb_Rs_22 {
    public String run() {
        return 1;
    }
    public Integer other() {
        return 'a';
    }
}
// next class
public class Sb_Rs_23 {
    public static String run() {
        return 1;
    }
}
// next class
public class Sb_Rs_24 {
    public class Nested {
        public String run() { return 1; }
    }
}
// next class
public class Sb_Rs_25 {
    public String run() {
        return
            1;
    }
}
// next class
public class Sb_Rs_26 {
    public void run() {
        return
            1;
    }
}
