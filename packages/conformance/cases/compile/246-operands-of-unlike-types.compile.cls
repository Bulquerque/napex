// A ternary or ?? with an Object side is an Object, so !, && and || refuse it.
public class Sb_Op_006 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = x ? 1 : 2.5;
    }
}
// next class
public class Sb_Op_007 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = x ? 'a' : o;
    }
}
// next class
public class Sb_Op_008 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = x ? o : 'a';
    }
}
// next class
public class Sb_Op_012 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = true && (x ?? o);
    }
}
// next class
public class Sb_Op_013 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Integer r = true && (x ?? o);
    }
}
// next class
public class Sb_Op_014 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = x && (x ?? o);
    }
}
// next class
public class Sb_Op_015 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Integer r = x && (x ?? o);
    }
}
// next class
public class Sb_Op_016 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = (x ?? o) || x;
    }
}
// next class
public class Sb_Op_017 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Integer r = (x ?? o) || x;
    }
}
// next class
public class Sb_Op_018 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = !(x ? o : true);
    }
}
// next class
public class Sb_Op_019 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Integer r = !(x ? o : true);
    }
}
// next class
public class Sb_Op_020 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = !(x ? true : o);
    }
}
// next class
public class Sb_Op_021 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Integer r = !(x ? true : o);
    }
}
// next class
public class Sb_Op_022 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = true && (o ?? x);
    }
}
// next class
public class Sb_Op_023 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Integer r = true && (o ?? x);
    }
}
// next class
public class Sb_Op_024 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = !(x ?? o);
    }
}
// next class
public class Sb_Op_025 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Integer r = !(x ?? o);
    }
}
// next class
public class Sb_Op_026 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = !(o ?? x);
    }
}
// next class
public class Sb_Op_027 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Integer r = !(o ?? x);
    }
}
// next class
public class Sb_Op_028 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = true && (x ? o : true);
    }
}
// next class
public class Sb_Op_029 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Integer r = true && (x ? o : true);
    }
}
// next class
public class Sb_Op_030 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = x ?? o;
    }
}
// next class
public class Sb_Op_032 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = x ? o : true;
    }
}
