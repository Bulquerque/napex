// What JSON.deserialize and deserializeStrict do into outputs, and into inputs in a test.
@IsTest
private class Tst_ConnectApiDeserializeOutputs {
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
    static void emptyObject() {
        List<String> out = new List<String>();
        try {
            out.add('' + JSON.deserialize('{}', ConnectApi.CredentialValue.class));
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            out.add('' + JSON.deserializeStrict('{}', ConnectApi.NamedCredential.class));
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void values() {
        List<String> out = new List<String>();
        try {
            out.add('' + JSON.deserialize('{"value":"sb-dummy","encrypted":true}', ConnectApi.CredentialValue.class));
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            out.add('' + JSON.deserializeStrict('{"value":"sb-dummy"}', ConnectApi.CredentialValue.class));
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void unknownKey() {
        List<String> out = new List<String>();
        try {
            out.add('' + JSON.deserialize('{"nope":1}', ConnectApi.CredentialValue.class));
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        try {
            out.add('' + JSON.deserializeStrict('{"nope":1}', ConnectApi.CredentialValue.class));
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void unknownEnum() {
        List<String> out = new List<String>();
        try {
            out.add('' + JSON.deserialize('{"principalType":"Nope"}', ConnectApi.Credential.class));
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void serializedOutput() {
        List<String> out = new List<String>();
        try {
            out.add('' + JSON.deserialize(JSON.serialize(filled()), ConnectApi.Credential.class));
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void nestedInput() {
        List<String> out = new List<String>();
        try {
            out.add('' + JSON.deserialize('{"value":"x"}', ConnectApi.CredentialValueInput.class));
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void topLevelInput() {
        List<String> out = new List<String>();
        try {
            out.add('' + JSON.deserialize('{"principalName":"x"}', ConnectApi.CredentialInput.class));
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }
}
