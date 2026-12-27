// Inputs and enums as map keys, in List.sort, in clone and in instanceof.
ConnectApi.CredentialValueInput a = new ConnectApi.CredentialValueInput();
a.value = 'b';
Map<ConnectApi.CredentialValueInput, Integer> m = new Map<ConnectApi.CredentialValueInput, Integer>{ a => 1 };
ConnectApi.CredentialValueInput same = new ConnectApi.CredentialValueInput();
same.value = 'b';
System.debug(m.get(same));
a.value = 'c';
System.debug(m.get(a));
Map<ConnectApi.CredentialPrincipalType, Integer> e = new Map<ConnectApi.CredentialPrincipalType, Integer>{ ConnectApi.CredentialPrincipalType.PerUserPrincipal => 1, ConnectApi.CredentialPrincipalType.NamedPrincipal => 2 };
System.debug(e);
System.debug(e.keySet());
List<ConnectApi.CredentialPrincipalType> types = new List<ConnectApi.CredentialPrincipalType>{ ConnectApi.CredentialPrincipalType.PerUserPrincipal, ConnectApi.CredentialPrincipalType.AwsStsPrincipal, ConnectApi.CredentialPrincipalType.NamedPrincipal, null };
try {
    types.sort();
    System.debug(types);
} catch (Exception x) {
    System.debug(x.getTypeName() + ': ' + x.getMessage());
}
List<ConnectApi.CredentialPrincipalType> two = new List<ConnectApi.CredentialPrincipalType>{ ConnectApi.CredentialPrincipalType.PerUserPrincipal, ConnectApi.CredentialPrincipalType.NamedPrincipal };
try {
    two.sort();
    System.debug(two);
} catch (Exception x) {
    System.debug(x.getTypeName() + ': ' + x.getMessage());
}
try {
    List<ConnectApi.CredentialValueInput> l = new List<ConnectApi.CredentialValueInput>{ a, new ConnectApi.CredentialValueInput() };
    l.sort();
    System.debug(l);
} catch (Exception x) {
    System.debug(x.getTypeName() + ': ' + x.getMessage());
}
ConnectApi.ExternalCredentialInput c = new ConnectApi.ExternalCredentialInput();
c.developerName = 'x';
c.parameters = new List<ConnectApi.ExternalCredentialParameterInput>{ new ConnectApi.ExternalCredentialParameterInput() };
ConnectApi.ExternalCredentialInput d = c.clone();
System.debug(c === d);
System.debug(c == d);
System.debug(c.parameters === d.parameters);
d.developerName = 'y';
System.debug(c.developerName);
Object o = a;
System.debug(o instanceof ConnectApi.CredentialValueInput);
System.debug(o instanceof ConnectApi.CredentialValue);
