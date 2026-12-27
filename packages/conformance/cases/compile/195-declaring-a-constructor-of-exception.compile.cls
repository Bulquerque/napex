public class Sb_OwnNoArgumentsException extends Exception {
    public Sb_OwnNoArgumentsException() {}
}
// next class
public class Sb_OwnTextException extends Exception {
    public Sb_OwnTextException(String a) {}
}
// next class
public class Sb_OwnCauseException extends Exception {
    public Sb_OwnCauseException(Exception a) {}
}
// next class
public class Sb_OwnTextCauseException extends Exception {
    public Sb_OwnTextCauseException(String a, Exception b) {}
}
// next class
public class Sb_OwnNumberException extends Exception {
    public Sb_OwnNumberException(Integer a) {}
}
// next class
public class Sb_OwnCauseTextException extends Exception {
    public Sb_OwnCauseTextException(Exception a, String b) {}
}
// next class
public class Sb_OwnSubCauseException extends Exception {
    public Sb_OwnSubCauseException(MathException a) {}
}
// next class
public class Sb_OwnLeaf {
    public virtual class Sb_OwnMiddleException extends Exception {}
    public class Sb_OwnLeafException extends Sb_OwnMiddleException {
        public Sb_OwnLeafException(String a) {}
    }
}
