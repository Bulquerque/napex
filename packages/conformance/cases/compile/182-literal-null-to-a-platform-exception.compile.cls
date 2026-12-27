public class Sb_PlatformExceptionNull {
    public static void run() {
        Object made = new MathException(null);
    }
}
// next class
public class Sb_PlatformExceptionTypedNull {
    public static void run() {
        Object made = new MathException((Exception) null);
        made = new MathException((String) null);
    }
}
