public class Sb_CastInteger {
    public static void run() {
        Exception x = (Exception) 1;
    }
}
// next class
public class Sb_CastText {
    public static void run() {
        Exception x = (Exception) 'a';
    }
}
// next class
public class Sb_CastLong {
    public static void run() {
        Exception x = (Exception) 1L;
    }
}
// next class
public class Sb_CastDecimal {
    public static void run() {
        Exception x = (Exception) 1.5;
    }
}
// next class
public class Sb_CastBoolean {
    public static void run() {
        Exception x = (Exception) true;
    }
}
// next class
public class Sb_CastDate {
    public static void run() {
        Date d = Date.today(); Exception x = (Exception) d;
    }
}
// next class
public class Sb_CastDatetime {
    public static void run() {
        Datetime d = Datetime.now(); Exception x = (Exception) d;
    }
}
// next class
public class Sb_CastTime {
    public static void run() {
        Time d = Time.newInstance(1, 1, 1, 1); Exception x = (Exception) d;
    }
}
// next class
public class Sb_CastBlob {
    public static void run() {
        Blob d = Blob.valueOf('a'); Exception x = (Exception) d;
    }
}
// next class
public class Sb_CastId {
    public static void run() {
        Id d = UserInfo.getUserId(); Exception x = (Exception) d;
    }
}
// next class
public class Sb_CastNull {
    public static void run() {
        Exception x = (Exception) null;
    }
}
// next class
public class Sb_CastAssigned {
    public static void run() {
        Exception x = 1;
    }
}
// next class
public class Sb_CastTextAssigned {
    public static void run() {
        Exception x = 'a';
    }
}
// next class
public class Sb_CastBack {
    public static void run() {
        Integer x = (Integer) new MathException();
    }
}
// next class
public class Sb_CastBackAssigned {
    public static void run() {
        String x = new MathException();
    }
}
// next class
public class Sb_CastBelow {
    public static void run() {
        MathException x = (MathException) 'a';
    }
}
// next class
public class Sb_CastBelowBack {
    public static void run() {
        Integer x = (Integer) (MathException) null;
    }
}
// next class
public class Sb_CastInstance {
    public static void run() {
        Boolean b = 1 instanceof Exception;
    }
}
// next class
public class Sb_CastObject {
    public static void run() {
        Object o = 1; Exception x = (Exception) o;
    }
}
