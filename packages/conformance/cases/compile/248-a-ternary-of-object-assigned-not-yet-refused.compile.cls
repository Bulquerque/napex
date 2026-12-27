// A ternary or ?? with an Object side, assigned to a narrower type.
public class Sb_Op_031 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Integer r = x ?? o;
    }
}
// next class
public class Sb_Op_033 {
    public void run(Boolean x, Object o, Id a, Account ac, Contact c, Integer n) {
        Integer r = x ? o : true;
    }
}
