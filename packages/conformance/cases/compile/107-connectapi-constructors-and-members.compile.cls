// The constructors and members of ConnectApi named credential types that compile.
public class Sb_C01 {
    public void f() {
        Object o = new ConnectApi.NamedCredential(developerName = 'x');
    }
}
// next class
public class Sb_C02 {
    public void f() {
        Object o = new ConnectApi.NamedCredential('x');
    }
}
// next class
public class Sb_C03 {
    public void f() {
        Object o = new ConnectApi.NamedCredentialInput(developerName = 'x');
    }
}
// next class
public class Sb_C04 {
    public void f() {
        Object o = new ConnectApi.NamedCredentialInput('x');
    }
}
// next class
public class Sb_C05 {
    public void f() {
        Object o = new ConnectApi.CredentialValueInput('x', true);
    }
}
// next class
public class Sb_C06 {
    public void f() {
        Object o = new ConnectApi.ExternalCredential(developerName = 'x');
    }
}
// next class
public class Sb_C07 {
    public void f() {
        String v = new ConnectApi.NamedCredentialInput().getBuildVersion().toString();
    }
}
// next class
public class Sb_C08 {
    public void f() {
        Integer i = new ConnectApi.NamedCredential().getBuildVersion();
    }
}
// next class
public class Sb_C09 {
    public void f() {
        Blob b = new ConnectApi.NamedCredential().getBuildVersion();
    }
}
// next class
public class Sb_C10 {
    public void f() {
        Blob b = new ConnectApi.NamedCredential().nope;
    }
}
// next class
public class Sb_C11 {
    public void f() {
        Object o = new ConnectApi.ExternalAuthIdentityProviderParameterType(); 
    }
}
// next class
public class Sb_C12 {
    public void f() {
        Object o = ConnectApi.ExternalAuthIdentityProviderParameterType.values();
    }
}
// next class
public class Sb_C13 {
    public void f() {
        Object o = ConnectApi.ExternalAuthIdentityProviderParamType.values();
    }
}
// next class
public class Sb_C14 {
    public void f() {
        Object o = new ConnectApi.NamedCredentials();
    }
}
// next class
public class Sb_C15 {
    public void f() {
        ConnectApi.NamedCredential a = new ConnectApi.NamedCredential(); ConnectApi.NamedCredential b = a.clone(); Blob x = a.clone();
    }
}
// next class
public class Sb_C16 {
    public void f() {
        Boolean b = new ConnectApi.NamedCredential() instanceof Object;
    }
}
// next class
public class Sb_C17 {
    public void f() {
        Object o = new ConnectApi.NamedCredential(); Boolean b = o instanceof ConnectApi.NamedCredential;
    }
}
// next class
public class Sb_C18 {
    public void f() {
        Integer c = new ConnectApi.NamedCredential().compareTo(new ConnectApi.NamedCredential());
    }
}
// next class
public class Sb_C19 {
    public void f() {
        ConnectApi.CredentialValue v = new ConnectApi.CredentialValue(); Blob b = v.equals(v);
    }
}
// next class
public class Sb_C20 {
    public void f() {
        Blob b = ConnectApi.CredentialPrincipalType.NamedPrincipal.name();
    }
}
