// What JSON.serialize writes for outputs, with and without suppressApexObjectNulls.
@IsTest
private class Tst_ConnectApiSerializeOutputs {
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
        out.add('' + JSON.serialize(new ConnectApi.OAuthCredentialAuthUrl()));
        out.add('' + JSON.serialize(new ConnectApi.OAuthCredentialAuthUrl(), true));
        out.add('' + JSON.serialize(new ConnectApi.NamedCredential()));
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void filledOutput() {
        List<String> out = new List<String>();
        out.add('' + JSON.serialize(filled()));
        out.add('' + JSON.serialize(filled(), true));
        out.add('' + JSON.serialize(filled(), false));
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void nestedOutput() {
        List<String> out = new List<String>();
        out.add('' + JSON.serialize(nested()));
        out.add('' + JSON.serialize(nested(), true));
        out.add('' + JSON.serialize(new List<Object>{ new ConnectApi.CredentialValue() }));
        out.add('' + JSON.serialize(new Map<String, Object>{ 'k' => new ConnectApi.CredentialValue() }, true));
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void prettyOutput() {
        List<String> out = new List<String>();
        out.add('' + JSON.serializePretty(filled(), true));
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void untypedOutput() {
        List<String> out = new List<String>();
        out.add('' + JSON.deserializeUntyped(JSON.serialize(nested(), true)));
        System.assertEquals('', String.join(out, '\n'));
    }
}
