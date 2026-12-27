// What String.valueOf, toString and string concatenation give for outputs.
@IsTest
private class Tst_ConnectApiPrintOutputs {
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
    static void emptyOutput() {
        List<String> out = new List<String>();
        out.add('' + new ConnectApi.CredentialValue());
        out.add('' + String.valueOf(new ConnectApi.CredentialValue()));
        out.add('' + new ConnectApi.CredentialValue().toString());
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void filledOutput() {
        List<String> out = new List<String>();
        out.add('' + filled());
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void nestedList() {
        List<String> out = new List<String>();
        out.add('' + nested());
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void insideCollections() {
        List<String> out = new List<String>();
        out.add('' + new List<ConnectApi.CredentialValue>{ new ConnectApi.CredentialValue() });
        out.add('' + new Map<String, ConnectApi.CredentialValue>{ 'k' => new ConnectApi.CredentialValue() });
        out.add('' + new Set<ConnectApi.CredentialValue>{ new ConnectApi.CredentialValue() });
        out.add('' + new List<Object>{ filled().principalType });
        System.assertEquals('', String.join(out, '\n'));
    }
}
