public class Sb_PrivateOverrideGetException extends Exception {
    private override String getMessage() { return null; }
}
// next class
public class Sb_PrivateBareGetException extends Exception {
    private String getMessage() { return null; }
}
// next class
public class Sb_WrongReturnBareException extends Exception {
    public Integer getMessage() { return 1; }
}
// next class
public class Sb_WrongReturnOverException extends Exception {
    public override Integer getMessage() { return 1; }
}
// next class
public class Sb_WrongCauseReturnException extends Exception {
    public override MathException getCause() { return null; }
}
