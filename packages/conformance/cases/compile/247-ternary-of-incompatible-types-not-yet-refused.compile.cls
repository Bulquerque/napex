// A ternary whose two sides have no type in common.
public class Sb_Op_000 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = true ? 'a' : 1;
    }
}
// next class
public class Sb_Op_001 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = true ? 1 : 'a';
    }
}
// next class
public class Sb_Op_002 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = x ? 'a' : 1;
    }
}
// next class
public class Sb_Op_003 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = x ? 1 : 'a';
    }
}
// next class
public class Sb_Op_004 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = x ? 1 : true;
    }
}
// next class
public class Sb_Op_005 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = x ? ac : c;
    }
}
// next class
public class Sb_Op_009 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = x ? Date.today() : 1;
    }
}
// next class
public class Sb_Op_010 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = x ? a : 1;
    }
}
// next class
public class Sb_Op_011 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Object r = x ? ac : 'a';
    }
}
