// Whether a class may extend a ConnectApi type, and which annotations let one be returned.
public class Sb_X01 extends ConnectApi.NamedCredential {}
// next class
public class Sb_X02 extends ConnectApi.NamedCredentialInput {}
// next class
public class Sb_X03 extends ConnectApi.ConnectApiException {}
// next class
public class Sb_X04 extends ConnectApi.NotFoundException {}
// next class
public class Sb_X05 extends ConnectApi.NamedCredentials {}
// next class
public class Sb_X06 {
    @AuraEnabled
    public static ConnectApi.NamedCredential f() { return null; }
}
// next class
public class Sb_X07 {
    @AuraEnabled
    public static void f(ConnectApi.NamedCredentialInput input) {}
}
// next class
public class Sb_X08 {
    @AuraEnabled
    public ConnectApi.NamedCredential output { get; set; }
}
// next class
public class Sb_X09 {
    public ConnectApi.NamedCredential output { get; set; }
    public ConnectApi.NamedCredentialInput input { get; set; }
}
// next class
public class Sb_X10 {
    @InvocableMethod
    public static List<ConnectApi.NamedCredential> f(List<String> names) { return null; }
}
