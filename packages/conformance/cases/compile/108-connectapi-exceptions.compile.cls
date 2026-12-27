// How the ConnectApi exceptions are built.
public class Sb_E01 {
    public void f() {
        Object o = new ConnectApi.ConnectApiException();
    }
}
// next class
public class Sb_E02 {
    public void f() {
        Object o = new ConnectApi.ConnectApiException('x');
    }
}
// next class
public class Sb_E03 {
    public void f() {
        Object o = new ConnectApi.ConnectApiException(new DmlException());
    }
}
// next class
public class Sb_E04 {
    public void f() {
        Object o = new ConnectApi.ConnectApiException('x', new DmlException());
    }
}
// next class
public class Sb_E05 {
    public void f() {
        Object o = new ConnectApi.NotFoundException();
    }
}
// next class
public class Sb_E06 {
    public void f() {
        Object o = new ConnectApi.NotFoundException('x');
    }
}
// next class
public class Sb_E07 {
    public void f() {
        Object o = new ConnectApi.NotFoundException(new DmlException());
    }
}
// next class
public class Sb_E08 {
    public void f() {
        Object o = new ConnectApi.NotFoundException('x', new DmlException());
    }
}
// next class
public class Sb_E09 {
    public void f() {
        Object o = new ConnectApi.RateLimitException();
    }
}
// next class
public class Sb_E10 {
    public void f() {
        Object o = new ConnectApi.RateLimitException('x');
    }
}
// next class
public class Sb_E11 {
    public void f() {
        Object o = new ConnectApi.RateLimitException(new DmlException());
    }
}
// next class
public class Sb_E12 {
    public void f() {
        Object o = new ConnectApi.RateLimitException('x', new DmlException());
    }
}
// next class
public class Sb_E25 {
    public void f() {
        ConnectApi.ConnectApiException e = null; Blob b = e.getErrorCode();
    }
}
// next class
public class Sb_E26 {
    public void f() {
        ConnectApi.ConnectApiException e = null; Blob b = e.getTypeName();
    }
}
// next class
public class Sb_E27 {
    public void f() {
        ConnectApi.ConnectApiException e = null; Blob b = e.getMessage();
    }
}
// next class
public class Sb_E28 {
    public void f() {
        ConnectApi.ConnectApiException e = null; Blob b = e.getCause();
    }
}
// next class
public class Sb_E29 {
    public void f() {
        ConnectApi.ConnectApiException e = null; Blob b = e.getLineNumber();
    }
}
// next class
public class Sb_E30 {
    public void f() {
        ConnectApi.ConnectApiException e = null; Blob b = e.getStackTraceString();
    }
}
// next class
public class Sb_E31 {
    public void f() {
        ConnectApi.ConnectApiException e = null; e.setMessage('x');
    }
}
// next class
public class Sb_E32 {
    public void f() {
        ConnectApi.ConnectApiException e = null; e.initCause(new DmlException());
    }
}
// next class
public class Sb_E33 {
    public void f() {
        ConnectApi.ConnectApiException e = null; Blob b = e.getInaccessibleFields();
    }
}
// next class
public class Sb_E34 {
    public void f() {
        ConnectApi.ConnectApiException e = null; Blob b = e.getDmlType();
    }
}
// next class
public class Sb_E35 {
    public void f() {
        ConnectApi.NotFoundException e = null; Blob b = e.getErrorCode();
    }
}
