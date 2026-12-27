// The form of an authorization URL for a named and a per-user principal, what differs between calls, and its JSON (card 174 Q84).
String mask(String s) {
    return s == null ? 'null' : s.replace(URL.getOrgDomainUrl().getHost(), '<host>').replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})(?=[A-Za-z0-9]*\\d{4})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>');
}
void said(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    System.debug(label + ': ' + e.getTypeName() + ': ' + mask(e.getMessage()) + code);
}
ConnectApi.ExternalAuthIdentityProviderInput provider(String name) {
    ConnectApi.ExternalAuthIdentityProviderInput i = new ConnectApi.ExternalAuthIdentityProviderInput();
    i.fullName = name;
    i.label = name;
    i.authenticationProtocol = ConnectApi.IdentityProviderAuthProtocol.OAuth;
    i.authenticationFlow = ConnectApi.IdentityProviderAuthFlow.AuthorizationCode;
    i.authorizeUrl = 'https://example.com/authorize';
    i.tokenUrl = 'https://example.com/token';
    return i;
}
void show(String label, ConnectApi.ExternalAuthIdentityProvider p) {
    System.debug(label + ': ' + mask(String.valueOf(p)));
}
void make(String label, ConnectApi.ExternalAuthIdentityProviderInput i) {
    try {
        show(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i));
    } catch (Exception e) {
        said(label, e);
    }
}
void get(String label, String name) {
    try {
        show(label, ConnectApi.NamedCredentials.getExternalAuthIdentityProvider(name));
    } catch (Exception e) {
        said(label, e);
    }
}
void drop(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalAuthIdentityProvider(name);
        System.debug(label + ': deleted');
    } catch (Exception e) {
        said(label, e);
    }
}
ConnectApi.ExternalAuthIdentityProviderInput plain = provider('Sb_Idp410');
make('provider', plain);
ConnectApi.ExternalAuthIdentityProviderInput extras = provider('Sb_Idp410Pkce');
ConnectApi.ExternalAuthIdentityProviderParameterInput pkce = new ConnectApi.ExternalAuthIdentityProviderParameterInput();
pkce.parameterType = ConnectApi.ExternalAuthIdentityProviderParamType.IdentityProviderOptions;
pkce.parameterName = 'PkceEnabled';
pkce.parameterValue = 'true';
ConnectApi.ExternalAuthIdentityProviderParameterInput extra = new ConnectApi.ExternalAuthIdentityProviderParameterInput();
extra.parameterType = ConnectApi.ExternalAuthIdentityProviderParamType.AuthorizeRequestQueryParameter;
extra.parameterName = 'prompt';
extra.parameterValue = 'consent';
extra.sequenceNumber = 1;
extras.parameters = new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ pkce, extra };
extras.authorizeUrl = 'https://example.com/authorize?audience=sb';
make('with pkce', extras);
// next transaction
String mask(String s) {
    return s == null ? 'null' : s.replace(URL.getOrgDomainUrl().getHost(), '<host>').replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})(?=[A-Za-z0-9]*\\d{4})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>');
}
void said(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    System.debug(label + ': ' + e.getTypeName() + ': ' + mask(e.getMessage()) + code);
}
ConnectApi.ExternalAuthIdentityProviderCredentialsInput secrets(List<String> pairs) {
    ConnectApi.ExternalAuthIdentityProviderCredentialsInput input = new ConnectApi.ExternalAuthIdentityProviderCredentialsInput();
    input.credentials = new List<ConnectApi.ExternalAuthIdentityProviderCredentialInput>();
    for (String pair : pairs) {
        ConnectApi.ExternalAuthIdentityProviderCredentialInput c = new ConnectApi.ExternalAuthIdentityProviderCredentialInput();
        c.credentialName = pair.substringBefore('=') == '<null>' ? null : pair.substringBefore('=');
        c.credentialValue = pair.substringAfter('=') == '<null>' ? null : pair.substringAfter('=');
        input.credentials.add(c);
    }
    return input;
}
void showc(String label, ConnectApi.ExternalAuthIdentityProviderCredentials c) {
    System.debug(label + ': ' + mask(String.valueOf(c)));
    System.debug(label + ' json: ' + mask(JSON.serialize(c)));
}
void createc(String label, String name, ConnectApi.ExternalAuthIdentityProviderCredentialsInput i) {
    try {
        showc(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProviderCredentials(name, i));
    } catch (Exception e) {
        said(label, e);
    }
}
void updatec(String label, String name, ConnectApi.ExternalAuthIdentityProviderCredentialsInput i) {
    try {
        showc(label, ConnectApi.NamedCredentials.updateExternalAuthIdentityProviderCredentials(name, i));
    } catch (Exception e) {
        said(label, e);
    }
}
void getc(String label, String name) {
    try {
        showc(label, ConnectApi.NamedCredentials.getExternalAuthIdentityProviderCredentials(name));
    } catch (Exception e) {
        said(label, e);
    }
}
createc('plain', 'Sb_Idp410', secrets(new List<String>{ 'clientId=sb-dummy-id', 'clientSecret=sb-dummy-secret' }));
createc('pkce', 'Sb_Idp410Pkce', secrets(new List<String>{ 'clientId=sb-dummy-id', 'clientSecret=sb-dummy-secret' }));
// next transaction
String mask(String s) {
    return s == null ? 'null' : s.replace(URL.getOrgDomainUrl().getHost(), '<host>').replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})(?=[A-Za-z0-9]*\\d{4})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>');
}
void said(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    System.debug(label + ': ' + e.getTypeName() + ': ' + mask(e.getMessage()) + code);
}
ConnectApi.ExternalCredentialInput external(String name, String protocol, String providerType, String providerName) {
    ConnectApi.ExternalCredentialInput i = new ConnectApi.ExternalCredentialInput();
    i.developerName = name;
    i.masterLabel = name;
    i.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.valueOf(protocol);
    i.parameters = new List<ConnectApi.ExternalCredentialParameterInput>();
    if (providerType != null) {
        ConnectApi.ExternalCredentialParameterInput x = new ConnectApi.ExternalCredentialParameterInput();
        x.parameterType = ConnectApi.ExternalCredentialParameterType.valueOf(providerType);
        x.parameterName = providerType;
        x.parameterValue = providerName;
        i.parameters.add(x);
    }
    i.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>();
    for (String principal : new List<String>{ 'Sb_Named', 'Sb_Each' }) {
        ConnectApi.ExternalCredentialPrincipalInput p = new ConnectApi.ExternalCredentialPrincipalInput();
        p.principalName = principal;
        p.principalType = principal == 'Sb_Each' ? ConnectApi.CredentialPrincipalType.PerUserPrincipal : ConnectApi.CredentialPrincipalType.NamedPrincipal;
        p.sequenceNumber = i.principals.size() + 1;
        i.principals.add(p);
    }
    return i;
}
void makeExt(String label, ConnectApi.ExternalCredentialInput i) {
    try {
        ConnectApi.NamedCredentials.createExternalCredential(i);
        System.debug(label + ': created');
    } catch (Exception e) {
        said(label, e);
    }
}
void dropExt(String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
    } catch (Exception e) {
        said('drop ' + name, e);
    }
}
makeExt('plain', external('Sb_Idp410Ec', 'OAuth', 'ExternalAuthIdentityProvider', 'Sb_Idp410'));
ConnectApi.ExternalCredentialInput scoped = external('Sb_Idp410Scoped', 'OAuth', 'ExternalAuthIdentityProvider', 'Sb_Idp410Pkce');
ConnectApi.ExternalCredentialParameterInput scope = new ConnectApi.ExternalCredentialParameterInput();
scope.parameterType = ConnectApi.ExternalCredentialParameterType.AuthParameter;
scope.parameterName = 'Scope';
scope.parameterValue = 'read write';
scoped.parameters.add(scope);
makeExt('scoped', scoped);
// next transaction
String mask(String s) {
    return s == null ? 'null' : s.replace(URL.getOrgDomainUrl().getHost(), '<host>').replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})(?=[A-Za-z0-9]*\\d{4})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>');
}
void said(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    System.debug(label + ': ' + e.getTypeName() + ': ' + mask(e.getMessage()) + code);
}
ConnectApi.ExternalAuthIdentityProviderInput provider(String name) {
    ConnectApi.ExternalAuthIdentityProviderInput i = new ConnectApi.ExternalAuthIdentityProviderInput();
    i.fullName = name;
    i.label = name;
    i.authenticationProtocol = ConnectApi.IdentityProviderAuthProtocol.OAuth;
    i.authenticationFlow = ConnectApi.IdentityProviderAuthFlow.AuthorizationCode;
    i.authorizeUrl = 'https://example.com/authorize';
    i.tokenUrl = 'https://example.com/token';
    return i;
}
void show(String label, ConnectApi.ExternalAuthIdentityProvider p) {
    System.debug(label + ': ' + mask(String.valueOf(p)));
}
void make(String label, ConnectApi.ExternalAuthIdentityProviderInput i) {
    try {
        show(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i));
    } catch (Exception e) {
        said(label, e);
    }
}
void get(String label, String name) {
    try {
        show(label, ConnectApi.NamedCredentials.getExternalAuthIdentityProvider(name));
    } catch (Exception e) {
        said(label, e);
    }
}
void drop(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalAuthIdentityProvider(name);
        System.debug(label + ': deleted');
    } catch (Exception e) {
        said(label, e);
    }
}
PermissionSet granted = new PermissionSet(Name = 'Sb_Idp410', Label = 'Sb_Idp410');
insert granted;
List<SObject> access = new List<SObject>{ new ObjectPermissions(ParentId = granted.Id, SobjectType = 'UserExternalCredential', PermissionsRead = true, PermissionsCreate = true, PermissionsEdit = true, PermissionsDelete = true) };
for (String name : new List<String>{ 'Sb_Idp410Ec', 'Sb_Idp410Scoped' }) {
    try {
        for (ConnectApi.ExternalCredentialPrincipal principal : ConnectApi.NamedCredentials.getExternalCredential(name).principals) {
            access.add(new SetupEntityAccess(ParentId = granted.Id, SetupEntityId = principal.id));
        }
    } catch (Exception e) {
        said('grant ' + name, e);
    }
}
insert access;
insert new PermissionSetAssignment(AssigneeId = UserInfo.getUserId(), PermissionSetId = granted.Id);
// next transaction
String mask(String s) {
    return s == null ? 'null' : s.replace(URL.getOrgDomainUrl().getHost(), '<host>').replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})(?=[A-Za-z0-9]*\\d{4})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>');
}
void said(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    System.debug(label + ': ' + e.getTypeName() + ': ' + mask(e.getMessage()) + code);
}
ConnectApi.OAuthCredentialAuthUrlInput ask(String ext, String principal) {
    ConnectApi.OAuthCredentialAuthUrlInput i = new ConnectApi.OAuthCredentialAuthUrlInput();
    i.externalCredential = ext;
    i.principalName = principal;
    i.principalType = principal == 'Sb_Each' || principal == 'Sb_RefPerUser' ? ConnectApi.CredentialPrincipalType.PerUserPrincipal : ConnectApi.CredentialPrincipalType.NamedPrincipal;
    return i;
}
Map<String, String> query(String address) {
    Map<String, String> found = new Map<String, String>();
    for (String pair : address.substringAfter('?').split('&')) found.put(pair.substringBefore('='), pair.substringAfter('='));
    return found;
}
String form(String name, String value) {
    Set<String> fresh = new Set<String>{ 'state', 'code_challenge', 'nonce' };
    if (!fresh.contains(name) && value.length() <= 200) return mask(value);
    return 'length ' + value.length() + (Pattern.matches('[A-Za-z0-9_-]+', value) ? ' base64url' : ' other');
}
String fetch(String label, ConnectApi.OAuthCredentialAuthUrlInput i) {
    Integer statements = Limits.getDmlStatements();
    Integer rows = Limits.getDmlRows();
    Integer queries = Limits.getQueries();
    String address;
    try {
        ConnectApi.OAuthCredentialAuthUrl result = ConnectApi.NamedCredentials.getOAuthCredentialAuthUrl(i);
        address = result.authenticationUrl;
        System.debug(label + ': ' + mask(address.substringBefore('?')));
        for (String name : query(address).keySet()) System.debug(label + ' ' + name + ' = ' + form(name, query(address).get(name)));
    } catch (Exception e) {
        said(label, e);
    }
    System.debug(label + ' counted ' + (Limits.getDmlStatements() - statements) + ' dml, ' + (Limits.getDmlRows() - rows) + ' rows, ' + (Limits.getQueries() - queries) + ' soql, ' + Limits.getCallouts() + ' callouts');
    return address;
}
for (String ext : new List<String>{ 'Sb_Idp410Ec', 'Sb_Idp410Scoped' }) {
    for (String principal : new List<String>{ 'Sb_Named', 'Sb_Each' }) {
        String first = fetch(ext + ' ' + principal, ask(ext, principal));
        String second = fetch(ext + ' ' + principal + ' again', ask(ext, principal));
        if (first == null || second == null) continue;
        for (String name : query(first).keySet()) if (query(first).get(name) != query(second).get(name)) System.debug(ext + ' ' + principal + ' differs: ' + name);
    }
}
try {
    Map<String, Object> read = (Map<String, Object>) JSON.deserializeUntyped(JSON.serialize(ConnectApi.NamedCredentials.getOAuthCredentialAuthUrl(ask('Sb_Idp410Ec', 'Sb_Named'))));
    System.debug(read.keySet());
    ConnectApi.OAuthCredentialAuthUrl result = ConnectApi.NamedCredentials.getOAuthCredentialAuthUrl(ask('Sb_Idp410Ec', 'Sb_Named'));
    System.debug(String.valueOf(result).substringBefore('?'));
} catch (Exception e) {
    said('json', e);
}
// next transaction
String mask(String s) {
    return s == null ? 'null' : s.replace(URL.getOrgDomainUrl().getHost(), '<host>').replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})(?=[A-Za-z0-9]*\\d{4})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>');
}
void said(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    System.debug(label + ': ' + e.getTypeName() + ': ' + mask(e.getMessage()) + code);
}
delete [SELECT Id FROM PermissionSetAssignment WHERE PermissionSet.Name = 'Sb_Idp410'];
delete [SELECT Id FROM PermissionSet WHERE Name = 'Sb_Idp410'];
// next transaction
String mask(String s) {
    return s == null ? 'null' : s.replace(URL.getOrgDomainUrl().getHost(), '<host>').replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})(?=[A-Za-z0-9]*\\d{4})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>');
}
void said(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    System.debug(label + ': ' + e.getTypeName() + ': ' + mask(e.getMessage()) + code);
}
ConnectApi.ExternalAuthIdentityProviderInput provider(String name) {
    ConnectApi.ExternalAuthIdentityProviderInput i = new ConnectApi.ExternalAuthIdentityProviderInput();
    i.fullName = name;
    i.label = name;
    i.authenticationProtocol = ConnectApi.IdentityProviderAuthProtocol.OAuth;
    i.authenticationFlow = ConnectApi.IdentityProviderAuthFlow.AuthorizationCode;
    i.authorizeUrl = 'https://example.com/authorize';
    i.tokenUrl = 'https://example.com/token';
    return i;
}
void show(String label, ConnectApi.ExternalAuthIdentityProvider p) {
    System.debug(label + ': ' + mask(String.valueOf(p)));
}
void make(String label, ConnectApi.ExternalAuthIdentityProviderInput i) {
    try {
        show(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i));
    } catch (Exception e) {
        said(label, e);
    }
}
void get(String label, String name) {
    try {
        show(label, ConnectApi.NamedCredentials.getExternalAuthIdentityProvider(name));
    } catch (Exception e) {
        said(label, e);
    }
}
void drop(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalAuthIdentityProvider(name);
        System.debug(label + ': deleted');
    } catch (Exception e) {
        said(label, e);
    }
}
ConnectApi.ExternalCredentialInput external(String name, String protocol, String providerType, String providerName) {
    ConnectApi.ExternalCredentialInput i = new ConnectApi.ExternalCredentialInput();
    i.developerName = name;
    i.masterLabel = name;
    i.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.valueOf(protocol);
    i.parameters = new List<ConnectApi.ExternalCredentialParameterInput>();
    if (providerType != null) {
        ConnectApi.ExternalCredentialParameterInput x = new ConnectApi.ExternalCredentialParameterInput();
        x.parameterType = ConnectApi.ExternalCredentialParameterType.valueOf(providerType);
        x.parameterName = providerType;
        x.parameterValue = providerName;
        i.parameters.add(x);
    }
    i.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>();
    for (String principal : new List<String>{ 'Sb_Named', 'Sb_Each' }) {
        ConnectApi.ExternalCredentialPrincipalInput p = new ConnectApi.ExternalCredentialPrincipalInput();
        p.principalName = principal;
        p.principalType = principal == 'Sb_Each' ? ConnectApi.CredentialPrincipalType.PerUserPrincipal : ConnectApi.CredentialPrincipalType.NamedPrincipal;
        p.sequenceNumber = i.principals.size() + 1;
        i.principals.add(p);
    }
    return i;
}
void makeExt(String label, ConnectApi.ExternalCredentialInput i) {
    try {
        ConnectApi.NamedCredentials.createExternalCredential(i);
        System.debug(label + ': created');
    } catch (Exception e) {
        said(label, e);
    }
}
void dropExt(String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
    } catch (Exception e) {
        said('drop ' + name, e);
    }
}
dropExt('Sb_Idp410Ec');
dropExt('Sb_Idp410Scoped');
drop('plain', 'Sb_Idp410');
drop('pkce', 'Sb_Idp410Pkce');
