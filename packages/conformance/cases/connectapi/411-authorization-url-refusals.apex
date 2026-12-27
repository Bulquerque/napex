// What an authorization URL refuses: inputs, protocols without a sign-in, a provider without credentials, no access, and what a return URL takes (card 174 Q85).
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
make('with', provider('Sb_Idp411'));
make('without', provider('Sb_Idp411No'));
ConnectApi.ExternalAuthIdentityProviderInput client = provider('Sb_Idp411Client');
client.authenticationFlow = ConnectApi.IdentityProviderAuthFlow.ClientCredentials;
make('client credentials', client);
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
createc('with', 'Sb_Idp411', secrets(new List<String>{ 'clientId=sb-dummy-id', 'clientSecret=sb-dummy-secret' }));
createc('client', 'Sb_Idp411Client', secrets(new List<String>{ 'clientId=sb-dummy-id', 'clientSecret=sb-dummy-secret' }));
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
makeExt('oauth', external('Sb_Idp411Ec', 'OAuth', 'ExternalAuthIdentityProvider', 'Sb_Idp411'));
makeExt('no credentials', external('Sb_Idp411NoEc', 'OAuth', 'ExternalAuthIdentityProvider', 'Sb_Idp411No'));
ConnectApi.ExternalCredentialInput clientOnly = external('Sb_Idp411ClEc', 'OAuth', 'ExternalAuthIdentityProvider', 'Sb_Idp411Client');
clientOnly.principals.remove(1);
makeExt('provider of client credentials', clientOnly);
makeExt('basic', external('Sb_Idp411Basic', 'Basic', null, null));
ConnectApi.ExternalCredentialInput custom = external('Sb_Idp411Custom', 'Custom', null, null);
custom.principals.remove(1);
makeExt('custom', custom);
makeExt('no provider', external('Sb_Idp411Bare', 'OAuth', null, null));
ConnectApi.ExternalCredentialInput grantType = external('Sb_Idp411Cc', 'OAuth', 'AuthProviderUrl', 'https://example.com/token');
grantType.authenticationProtocolVariant = ConnectApi.CredentialAuthenticationProtocolVariant.ClientCredentialsClientSecret;
grantType.principals.remove(1);
makeExt('client credentials variant', grantType);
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
fetch('no access named', ask('Sb_Idp411Ec', 'Sb_Named'));
fetch('no access per user', ask('Sb_Idp411Ec', 'Sb_Each'));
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
PermissionSet granted = new PermissionSet(Name = 'Sb_Idp411', Label = 'Sb_Idp411');
insert granted;
List<SObject> access = new List<SObject>{ new ObjectPermissions(ParentId = granted.Id, SobjectType = 'UserExternalCredential', PermissionsRead = true, PermissionsCreate = true, PermissionsEdit = true, PermissionsDelete = true) };
for (String name : new List<String>{ 'Sb_Idp411Ec', 'Sb_Idp411NoEc', 'Sb_Idp411ClEc', 'Sb_Idp411Basic', 'Sb_Idp411Custom', 'Sb_Idp411Bare', 'Sb_Idp411Cc' }) {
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
fetch('null input', null);
fetch('empty input', new ConnectApi.OAuthCredentialAuthUrlInput());
ConnectApi.OAuthCredentialAuthUrlInput i = ask('Sb_Idp411Ec', 'Sb_Named');
i.externalCredential = null;
fetch('null external', i);
i.externalCredential = '';
fetch('empty external', i);
i = ask('Sb_Idp411Ec', 'Sb_Named');
i.principalName = null;
fetch('null principal', i);
i.principalName = '';
fetch('empty principal', i);
i = ask('Sb_Idp411Ec', 'Sb_Named');
i.principalType = null;
fetch('null type', i);
i.principalType = ConnectApi.CredentialPrincipalType.PerUserPrincipal;
fetch('wrong type', i);
i.principalType = ConnectApi.CredentialPrincipalType.AwsStsPrincipal;
fetch('aws type', i);
fetch('unknown external', ask('Sb_Idp411Nope', 'Sb_Named'));
fetch('unknown principal', ask('Sb_Idp411Ec', 'Sb_Nope'));
fetch('other case', ask('sb_idp411ec', 'sb_named'));
for (String name : new List<String>{ 'No', 'Cl', 'Basic', 'Custom', 'Bare', 'Cc' }) {
    String ext = 'Sb_Idp411' + name + (name == 'No' || name == 'Cl' ? 'Ec' : '');
    fetch(name, ask(ext, 'Sb_Named'));
}
i = ask('Sb_Idp411Ec', 'Sb_Named');
for (String back : new List<String>{ '', '/lightning/setup/NamedCredential/home', 'sb/relative', URL.getOrgDomainUrl().toExternalForm() + '/lightning/page/home', 'https://example.com/back', 'http://example.com/back', 'sb not a url', '//example.com/x', 'javascript:alert(1)', '/' + 'a'.repeat(3000) }) {
    i.returnUrl = back;
    fetch('returnUrl ' + mask(back).left(60), i);
}
// next transaction
String mask(String s) {
    return s == null ? 'null' : s.replace(URL.getOrgDomainUrl().getHost(), '<host>').replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})(?=[A-Za-z0-9]*\\d{4})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>');
}
void said(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    System.debug(label + ': ' + e.getTypeName() + ': ' + mask(e.getMessage()) + code);
}
delete [SELECT Id FROM PermissionSetAssignment WHERE PermissionSet.Name = 'Sb_Idp411'];
delete [SELECT Id FROM PermissionSet WHERE Name = 'Sb_Idp411'];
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
for (String name : new List<String>{ 'Ec', 'NoEc', 'ClEc', 'Basic', 'Custom', 'Bare', 'Cc' }) dropExt('Sb_Idp411' + name);
drop('with', 'Sb_Idp411');
drop('without', 'Sb_Idp411No');
drop('client', 'Sb_Idp411Client');
