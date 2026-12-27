// When two outputs are equal by ==, equals and ===, and whether they share a hash code and a Set entry.
@IsTest
private class Tst_ConnectApiEqualOutputs {
static ConnectApi.Credential filled() {
    ConnectApi.CredentialValue secret = new ConnectApi.CredentialValue();
    secret.value = 'sb-dummy';
    secret.encrypted = true;
    ConnectApi.Credential c = new ConnectApi.Credential();
    c.externalCredential = 'Sb_Ec';
    c.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
    c.revision = 3;
    c.credentials = new Map<String, ConnectApi.CredentialValue>{ 'b' => secret, 'a' => new ConnectApi.CredentialValue() };
    return c;
}
static ConnectApi.ExternalCredential nested() {
    ConnectApi.ExternalCredential e = new ConnectApi.ExternalCredential();
    e.developerName = 'Sb "Ec"';
    e.parameters = new List<ConnectApi.ExternalCredentialParameter>{ new ConnectApi.ExternalCredentialParameter() };
    e.principals = new List<ConnectApi.ExternalCredentialPrincipal>();
    return e;
}

    @IsTest
    static void emptyOutputs() {
        List<String> out = new List<String>();
        ConnectApi.CredentialValue a = new ConnectApi.CredentialValue();
        ConnectApi.CredentialValue b = new ConnectApi.CredentialValue();
        out.add('== ' + (a == b));
        out.add('equals ' + a.equals(b));
        out.add('=== ' + (a === b));
        out.add('self ' + (a === a));
        out.add('hash ' + (a.hashCode() == b.hashCode()));
        out.add('set ' + new Set<ConnectApi.CredentialValue>{ a, b }.size());
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void sameAndDifferentValues() {
        List<String> out = new List<String>();
        ConnectApi.Credential a = filled();
        ConnectApi.Credential b = filled();
        out.add('== ' + (a == b));
        out.add('equals ' + a.equals(b));
        out.add('hash ' + (a.hashCode() == b.hashCode()));
        out.add('set ' + new Set<ConnectApi.Credential>{ a, b }.size());
        out.add('indexOf ' + new List<ConnectApi.Credential>{ a }.indexOf(b));
        b.credentials.get('b').value = 'SB-DUMMY';
        out.add('case in a nested value ' + (a == b));
        b.credentials.get('b').value = 'other';
        out.add('other nested value ' + (a == b));
        out.add('null ' + a.equals(null));
        Object o = new ConnectApi.ExternalCredential();
        out.add('other type ' + a.equals(o));
        System.assertEquals('', String.join(out, '\n'));
    }
}
