// Which ConnectApi exception is a parent of which, and other follow-ups of the named credential types.
public class Sb_H01 {
    public void f() {
        ConnectApi.ConnectApiException a = null; ConnectApi.NotFoundException b = a;
    }
}
// next class
public class Sb_H02 {
    public void f() {
        ConnectApi.ConnectApiException a = null; ConnectApi.RateLimitException b = a;
    }
}
// next class
public class Sb_H03 {
    public void f() {
        ConnectApi.ConnectApiException a = null; Exception b = a;
    }
}
// next class
public class Sb_H04 {
    public void f() {
        ConnectApi.NotFoundException a = null; ConnectApi.ConnectApiException b = a;
    }
}
// next class
public class Sb_H05 {
    public void f() {
        ConnectApi.NotFoundException a = null; ConnectApi.RateLimitException b = a;
    }
}
// next class
public class Sb_H06 {
    public void f() {
        ConnectApi.NotFoundException a = null; Exception b = a;
    }
}
// next class
public class Sb_H07 {
    public void f() {
        ConnectApi.RateLimitException a = null; ConnectApi.ConnectApiException b = a;
    }
}
// next class
public class Sb_H08 {
    public void f() {
        ConnectApi.RateLimitException a = null; ConnectApi.NotFoundException b = a;
    }
}
// next class
public class Sb_H09 {
    public void f() {
        ConnectApi.RateLimitException a = null; Exception b = a;
    }
}
// next class
public class Sb_H10 {
    public void f() {
        Exception a = null; ConnectApi.ConnectApiException b = a;
    }
}
// next class
public class Sb_H11 {
    public void f() {
        Exception a = null; ConnectApi.NotFoundException b = a;
    }
}
// next class
public class Sb_H12 {
    public void f() {
        Exception a = null; ConnectApi.RateLimitException b = a;
    }
}
// next class
public class Sb_OopsException extends ConnectApi.ConnectApiException {}
// next class
public class Sb_LostException extends ConnectApi.NotFoundException {}
// next class
public class Sb_I1 {
    public void f() {
        Boolean b = new ConnectApi.NamedCredential() instanceof ConnectApi.NamedCredential;
    }
}
// next class
public class Sb_I2 {
    public void f() {
        Boolean b = new ConnectApi.CredentialValue() instanceof Object;
    }
}
// next class
public class Sb_I3 {
    public void f() {
        Boolean b = ConnectApi.CredentialPrincipalType.NamedPrincipal instanceof Object;
    }
}
// next class
// apiVersion: 56.0
public class Sb_V56Variable {
    public void f(ConnectApi.NamedCredentialInput input) {
        ConnectApi.NamedCredentials.createNamedCredential(input);
    }
}
