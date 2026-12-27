// Outputs as map keys, in List.sort, in clone and in instanceof.
@IsTest
private class Tst_ConnectApiOutputsInCollections {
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
    static void mapKey() {
        List<String> out = new List<String>();
        ConnectApi.CredentialValue a = new ConnectApi.CredentialValue();
        a.value = 'b';
        Map<ConnectApi.CredentialValue, Integer> m = new Map<ConnectApi.CredentialValue, Integer>{ a => 1 };
        ConnectApi.CredentialValue same = new ConnectApi.CredentialValue();
        same.value = 'b';
        out.add('equal key ' + m.get(same));
        a.value = 'c';
        out.add('mutated key ' + m.get(a));
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void sorted() {
        List<String> out = new List<String>();
        try {
            List<ConnectApi.CredentialValue> l = new List<ConnectApi.CredentialValue>{ new ConnectApi.CredentialValue(), new ConnectApi.CredentialValue() };
            l.sort();
            out.add('sorted ' + l.size());
        } catch (Exception e) {
            out.add(e.getTypeName() + ': ' + e.getMessage());
        }
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void cloned() {
        List<String> out = new List<String>();
        ConnectApi.Credential a = filled();
        ConnectApi.Credential b = a.clone();
        out.add('=== ' + (a === b));
        out.add('== ' + (a == b));
        out.add('nested === ' + (a.credentials === b.credentials));
        b.externalCredential = 'y';
        out.add(a.externalCredential);
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void typeTests() {
        List<String> out = new List<String>();
        Object o = filled();
        out.add('own ' + (o instanceof ConnectApi.Credential));
        out.add('other ' + (o instanceof ConnectApi.ExternalCredential));
        out.add('input ' + (o instanceof ConnectApi.CredentialInput));
        System.assertEquals('', String.join(out, '\n'));
    }
}
