// An authorization URL after uncommitted DML, and for credentials made in the same transaction (card 174 Q86, Q87).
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
make('provider', provider('Sb_Idp416'));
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
createc('credentials', 'Sb_Idp416', secrets(new List<String>{ 'clientId=sb-dummy-id', 'clientSecret=sb-dummy-secret' }));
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
makeExt('external', external('Sb_Idp416Ec', 'OAuth', 'ExternalAuthIdentityProvider', 'Sb_Idp416'));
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
PermissionSet granted = new PermissionSet(Name = 'Sb_Idp416', Label = 'Sb_Idp416');
insert granted;
List<SObject> access = new List<SObject>{ new ObjectPermissions(ParentId = granted.Id, SobjectType = 'UserExternalCredential', PermissionsRead = true, PermissionsCreate = true, PermissionsEdit = true, PermissionsDelete = true) };
for (String name : new List<String>{ 'Sb_Idp416Ec' }) {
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
insert new Account(Name = 'Sb_Idp416');
fetch('after record dml', ask('Sb_Idp416Ec', 'Sb_Named'));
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
insert new PermissionSet(Name = 'Sb_Idp416b', Label = 'Sb_Idp416b');
fetch('after setup dml', ask('Sb_Idp416Ec', 'Sb_Named'));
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
Savepoint before = Database.setSavepoint();
fetch('after savepoint', ask('Sb_Idp416Ec', 'Sb_Named'));
try {
    Database.rollback(before);
    System.debug('rolled back');
} catch (Exception e) {
    said('rollback', e);
}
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
fetch('first', ask('Sb_Idp416Ec', 'Sb_Named'));
try {
    insert new Account(Name = 'Sb_Idp416b');
    System.debug('record dml after url: inserted');
} catch (Exception e) {
    said('record dml after url', e);
}
try {
    insert new PermissionSet(Name = 'Sb_Idp416c', Label = 'Sb_Idp416c');
    System.debug('setup dml after url: inserted');
} catch (Exception e) {
    said('setup dml after url', e);
}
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
fetch('before setup dml', ask('Sb_Idp416Ec', 'Sb_Named'));
try {
    insert new PermissionSet(Name = 'Sb_Idp416d', Label = 'Sb_Idp416d');
    System.debug('setup dml straight after url: inserted');
} catch (Exception e) {
    said('setup dml straight after url', e);
}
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
makeExt('same transaction', external('Sb_Idp416New', 'OAuth', 'ExternalAuthIdentityProvider', 'Sb_Idp416'));
fetch('made in this transaction', ask('Sb_Idp416New', 'Sb_Named'));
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
fetch('held deployed credential', ask('Sb_RefHeldOauth', 'Sb_RefNamed'));
// next transaction
String mask(String s) {
    return s == null ? 'null' : s.replace(URL.getOrgDomainUrl().getHost(), '<host>').replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})(?=[A-Za-z0-9]*\\d{4})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>');
}
void said(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    System.debug(label + ': ' + e.getTypeName() + ': ' + mask(e.getMessage()) + code);
}
delete [SELECT Id FROM PermissionSetAssignment WHERE PermissionSet.Name = 'Sb_Idp416'];
delete [SELECT Id FROM PermissionSet WHERE Name = 'Sb_Idp416'];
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
dropExt('Sb_Idp416Ec');
dropExt('Sb_Idp416New');
drop('provider', 'Sb_Idp416');
// next transaction
String mask(String s) {
    return s == null ? 'null' : s.replace(URL.getOrgDomainUrl().getHost(), '<host>').replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})(?=[A-Za-z0-9]*\\d{4})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>');
}
void said(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    System.debug(label + ': ' + e.getTypeName() + ': ' + mask(e.getMessage()) + code);
}
delete [SELECT Id FROM PermissionSet WHERE Name LIKE 'Sb_Idp416%'];
// next transaction
String mask(String s) {
    return s == null ? 'null' : s.replace(URL.getOrgDomainUrl().getHost(), '<host>').replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})(?=[A-Za-z0-9]*\\d{4})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>');
}
void said(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    System.debug(label + ': ' + e.getTypeName() + ': ' + mask(e.getMessage()) + code);
}
delete [SELECT Id FROM Account WHERE Name LIKE 'Sb_Idp416%'];
