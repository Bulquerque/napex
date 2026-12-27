// A ?: or ?? of an Id and a String takes the type of the first: assigned, returned or an operand.
public class Sb_Mx_000 {
    public void run(Id a, Id b, String s, Boolean x) {
        Integer i = a ?? 'x';
    }
}
// next class
public class Sb_Mx_001 {
    public Integer run(Id a, Id b, String s, Boolean x) {
        return a ?? 'x';
    }
}
// next class
public class Sb_Mx_002 {
    public void run(Id a, Id b, String s, Boolean x) {
        Integer i = 'x' ?? a;
    }
}
// next class
public class Sb_Mx_003 {
    public Integer run(Id a, Id b, String s, Boolean x) {
        return 'x' ?? a;
    }
}
// next class
public class Sb_Mx_004 {
    public void run(Id a, Id b, String s, Boolean x) {
        Integer i = s ?? a;
    }
}
// next class
public class Sb_Mx_005 {
    public Integer run(Id a, Id b, String s, Boolean x) {
        return s ?? a;
    }
}
// next class
public class Sb_Mx_006 {
    public void run(Id a, Id b, String s, Boolean x) {
        Integer i = a ?? s;
    }
}
// next class
public class Sb_Mx_007 {
    public Integer run(Id a, Id b, String s, Boolean x) {
        return a ?? s;
    }
}
// next class
public class Sb_Mx_008 {
    public void run(Id a, Id b, String s, Boolean x) {
        Integer i = x ? a : '';
    }
}
// next class
public class Sb_Mx_009 {
    public Integer run(Id a, Id b, String s, Boolean x) {
        return x ? a : '';
    }
}
// next class
public class Sb_Mx_010 {
    public void run(Id a, Id b, String s, Boolean x) {
        Integer i = x ? '' : a;
    }
}
// next class
public class Sb_Mx_011 {
    public Integer run(Id a, Id b, String s, Boolean x) {
        return x ? '' : a;
    }
}
// next class
public class Sb_Mx_012 {
    public void run(Id a, Id b, String s, Boolean x) {
        Integer i = x ? a : s;
    }
}
// next class
public class Sb_Mx_013 {
    public Integer run(Id a, Id b, String s, Boolean x) {
        return x ? a : s;
    }
}
// next class
public class Sb_Mx_014 {
    public void run(Id a, Id b, String s, Boolean x) {
        Integer i = x ? s : a;
    }
}
// next class
public class Sb_Mx_015 {
    public Integer run(Id a, Id b, String s, Boolean x) {
        return x ? s : a;
    }
}
// next class
public class Sb_Mx_016 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (a ?? 'x') + (a ?? 'x');
    }
}
// next class
public class Sb_Mx_017 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (a ?? 'x') + 1;
    }
}
// next class
public class Sb_Mx_018 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = 1 + (a ?? 'x');
    }
}
// next class
public class Sb_Mx_019 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (a ?? 'x') - 1;
    }
}
// next class
public class Sb_Mx_020 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = -(a ?? 'x');
    }
}
// next class
public class Sb_Mx_021 {
    public void run(Id a, Id b, String s, Boolean x) {
        Id v = a ?? 'x';
        String t = a ?? 'x';
    }
}
// next class
public class Sb_Mx_022 {
    public Id run(Id a, Id b, String s, Boolean x) {
        return a ?? 'x';
    }
}
// next class
public class Sb_Mx_023 {
    public String run(Id a, Id b, String s, Boolean x) {
        return a ?? 'x';
    }
}
// next class
public class Sb_Mx_024 {
    public void run(Id a, Id b, String s, Boolean x) {
        SObject o = a ?? 'x';
    }
}
// next class
public class Sb_Mx_026 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (a ?? 'x').getSObjectType();
    }
}
// next class
public class Sb_Mx_027 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = ('x' ?? a) + ('x' ?? a);
    }
}
// next class
public class Sb_Mx_028 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = ('x' ?? a) + 1;
    }
}
// next class
public class Sb_Mx_029 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = 1 + ('x' ?? a);
    }
}
// next class
public class Sb_Mx_030 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = ('x' ?? a) - 1;
    }
}
// next class
public class Sb_Mx_031 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = -('x' ?? a);
    }
}
// next class
public class Sb_Mx_032 {
    public void run(Id a, Id b, String s, Boolean x) {
        Id v = 'x' ?? a;
        String t = 'x' ?? a;
    }
}
// next class
public class Sb_Mx_033 {
    public Id run(Id a, Id b, String s, Boolean x) {
        return 'x' ?? a;
    }
}
// next class
public class Sb_Mx_034 {
    public String run(Id a, Id b, String s, Boolean x) {
        return 'x' ?? a;
    }
}
// next class
public class Sb_Mx_035 {
    public void run(Id a, Id b, String s, Boolean x) {
        SObject o = 'x' ?? a;
    }
}
// next class
public class Sb_Mx_036 {
    public void run(Id a, Id b, String s, Boolean x) {
        Integer i = ('x' ?? a).length();
    }
}
// next class
public class Sb_Mx_038 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (x ? a : '') + (x ? a : '');
    }
}
// next class
public class Sb_Mx_039 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (x ? a : '') + 1;
    }
}
// next class
public class Sb_Mx_040 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = 1 + (x ? a : '');
    }
}
// next class
public class Sb_Mx_041 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (x ? a : '') - 1;
    }
}
// next class
public class Sb_Mx_042 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = -(x ? a : '');
    }
}
// next class
public class Sb_Mx_043 {
    public void run(Id a, Id b, String s, Boolean x) {
        Id v = x ? a : '';
        String t = x ? a : '';
    }
}
// next class
public class Sb_Mx_044 {
    public Id run(Id a, Id b, String s, Boolean x) {
        return x ? a : '';
    }
}
// next class
public class Sb_Mx_045 {
    public String run(Id a, Id b, String s, Boolean x) {
        return x ? a : '';
    }
}
// next class
public class Sb_Mx_046 {
    public void run(Id a, Id b, String s, Boolean x) {
        SObject o = x ? a : '';
    }
}
// next class
public class Sb_Mx_048 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (x ? a : '').getSObjectType();
    }
}
// next class
public class Sb_Mx_049 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (x ? '' : a) + (x ? '' : a);
    }
}
// next class
public class Sb_Mx_050 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (x ? '' : a) + 1;
    }
}
// next class
public class Sb_Mx_051 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = 1 + (x ? '' : a);
    }
}
// next class
public class Sb_Mx_052 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (x ? '' : a) - 1;
    }
}
// next class
public class Sb_Mx_053 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = -(x ? '' : a);
    }
}
// next class
public class Sb_Mx_054 {
    public void run(Id a, Id b, String s, Boolean x) {
        Id v = x ? '' : a;
        String t = x ? '' : a;
    }
}
// next class
public class Sb_Mx_055 {
    public Id run(Id a, Id b, String s, Boolean x) {
        return x ? '' : a;
    }
}
// next class
public class Sb_Mx_056 {
    public String run(Id a, Id b, String s, Boolean x) {
        return x ? '' : a;
    }
}
// next class
public class Sb_Mx_057 {
    public void run(Id a, Id b, String s, Boolean x) {
        SObject o = x ? '' : a;
    }
}
// next class
public class Sb_Mx_058 {
    public void run(Id a, Id b, String s, Boolean x) {
        Integer i = (x ? '' : a).length();
    }
}
// next class
public class Sb_Mx_060 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = a + a;
    }
}
// next class
public class Sb_Mx_061 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (a ?? b) + 1;
    }
}
// next class
public class Sb_Mx_063 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (x ? a : b) + (x ? a : b);
    }
}
// next class
public class Sb_Mx_064 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (a ?? 'x') * (a ?? 'y');
    }
}
// next class
public class Sb_Mx_065 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (x ? a : '') + (x ? a : '');
    }
}
// next class
public class Sb_Mx_066 {
    public void run(Id a, Id b, String s, Boolean x) {
        Object o = (a ?? 'x') + (a ?? 'y') + 1;
    }
}
// next class
public class Sb_Mx_067 {
    public void run(Id a, Id b, String s, Boolean x) {
        Integer n = 0;
        n += (a ?? 'x');
    }
}
// next class
public class Sb_Mx_068 {
    public void run(Id a, Id b, String s, Boolean x) {
        String t = '';
        t += (a ?? 'x');
    }
}
// next class
public class Sb_Mx_069 {
    public void run(Id a, Id b, String s, Boolean x) {
        Id v = a;
        v += (a ?? 'x');
    }
}
// next class
public class Sb_Mx_100 {
    public void run(Id a, Boolean x) {
        Object o = (a ?? 'x') + (a ?? 'y');
    }
}
// next class
public class Sb_Mx_101 {
    public void run(Id a, Boolean x) {
        Object o = (x ? a : '') + (x ? a : '');
    }
}
// next class
public class Sb_Mx_102 {
    public void run(Id a, Boolean x) {
        Object o = ('x' ?? a) + ('y' ?? a);
    }
}
