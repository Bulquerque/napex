// Methods of the other type on a mix of an Id and a String, and arithmetic on an Id beside null.
public class Sb_Mx_025 {
    public void run(Id a, Id b, String s, Boolean x) {
        Integer i = (a ?? 'x').length();
    }
}
// next class
public class Sb_Mx_037 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = ('x' ?? a).getSObjectType();
    }
}
// next class
public class Sb_Mx_047 {
    public void run(Id a, Id b, String s, Boolean x) {
        Integer i = (x ? a : '').length();
    }
}
// next class
public class Sb_Mx_059 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (x ? '' : a).getSObjectType();
    }
}
// next class
public class Sb_Mx_062 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (x ? a : null) + 1;
    }
}
