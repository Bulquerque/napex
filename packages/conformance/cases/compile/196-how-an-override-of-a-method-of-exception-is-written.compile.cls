public class Sb_QualifiedGetMessageException extends Exception {
    public override System.String getMessage() { return null; }
}
// next class
public class Sb_QualifiedGetCauseException extends Exception {
    public override System.Exception getCause() { return null; }
}
// next class
public class Sb_QualifiedGetLineException extends Exception {
    public override System.Integer getLineNumber() { return null; }
}
// next class
public class Sb_QualifiedSetMessageException extends Exception {
    public override void setMessage(System.String text) {}
}
// next class
public class Sb_WrongToStringException extends Exception {
    public override Integer toString() { return 1; }
}
// next class
public class Sb_BareWrongToStringException extends Exception {
    public Integer toString() { return 1; }
}
// next class
public class Sb_PrivateToStringException extends Exception {
    private override String toString() { return null; }
}
// next class
public class Sb_BarePrivateToStringException extends Exception {
    private String toString() { return null; }
}
// next class
public class Sb_UnmarkedToStringException extends Exception {
    String toString() { return null; }
}
// next class
public class Sb_ProtectedToStringException extends Exception {
    protected override String toString() { return null; }
}
// next class
public class Sb_UnmarkedOverrideException extends Exception {
    override String getMessage() { return null; }
}
// next class
public class Sb_ProtectedOverrideException extends Exception {
    protected override String getMessage() { return null; }
}
// next class
public class Sb_UnmarkedPlainException extends Exception {
    String getMessage() { return null; }
}
// next class
public class Sb_WrongGetMessageException extends Exception {
    public override System.Integer getMessage() { return null; }
}
