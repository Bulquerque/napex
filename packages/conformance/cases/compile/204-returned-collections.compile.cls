// A returned collection where the method returns another one.
public class Sb_Rl_00 {
    public List<String> run(List<Integer> v) {
        return v;
    }
}
// next class
public class Sb_Rl_01 {
    public List<Decimal> run(List<Integer> v) {
        return v;
    }
}
// next class
public class Sb_Rl_02 {
    public List<Integer> run(List<Decimal> v) {
        return v;
    }
}
// next class
public class Sb_Rl_03 {
    public List<String> run(List<Object> v) {
        return v;
    }
}
// next class
public class Sb_Rl_04 {
    public List<Account> run(List<SObject> v) {
        return v;
    }
}
// next class
public class Sb_Rl_05 {
    public Set<Long> run(Set<Integer> v) {
        return v;
    }
}
// next class
public class Sb_Rl_06 {
    public Set<Id> run(Set<String> v) {
        return v;
    }
}
// next class
public class Sb_Rl_07 {
    public Set<Integer> run(List<Integer> v) {
        return v;
    }
}
// next class
public class Sb_Rl_08 {
    public List<Integer> run(Set<Integer> v) {
        return v;
    }
}
// next class
public class Sb_Rl_09 {
    public String run(List<String> v) {
        return v;
    }
}
// next class
public class Sb_Rl_10 {
    public List<String> run(String v) {
        return v;
    }
}
// next class
public class Sb_Rl_11 {
    public Map<String,String> run(Map<String,Integer> v) {
        return v;
    }
}
// next class
public class Sb_Rl_12 {
    public Map<String,String> run(Map<String,Object> v) {
        return v;
    }
}
// next class
public class Sb_Rl_13 {
    public Map<String,Decimal> run(Map<String,Integer> v) {
        return v;
    }
}
// next class
public class Sb_Rl_14 {
    public Iterable<String> run(List<Integer> v) {
        return v;
    }
}
// next class
public class Sb_Rl_15 {
    public List<String> run(Map<String,String> v) {
        return v;
    }
}
// next class
public class Sb_Rl_16 {
    public List<String> run() {
        return new List<Integer>();
    }
}
// next class
public class Sb_Rl_17 {
    public List<String> run() {
        return new List<Integer>{ 1 };
    }
}
// next class
public class Sb_Rl_18 {
    public virtual class Base {}
    public class Sub extends Base {}
    public List<Sub> run(List<Base> v) { return v; }
}
