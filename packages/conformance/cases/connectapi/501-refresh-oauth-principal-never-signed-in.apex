// Refreshing an OAuth credential nobody signed in to, as a named and as a per-user principal: the result, the DML it counts, and a per-user principal before and after an authorization URL was asked for.
ConnectApi.ExternalAuthIdentityProviderInput provider = new ConnectApi.ExternalAuthIdentityProviderInput();
provider.fullName = 'Sb_Ref501Idp';
provider.label = 'Sb_Ref501Idp';
provider.authenticationProtocol = ConnectApi.IdentityProviderAuthProtocol.OAuth;
provider.authenticationFlow = ConnectApi.IdentityProviderAuthFlow.AuthorizationCode;
provider.clientAuthentication = ConnectApi.IdentityProviderClientAuth.ClientSecretBasic;
provider.authorizeUrl = 'https://example.com/authorize';
provider.tokenUrl = 'https://example.com/token';
ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(provider);
// next transaction
ConnectApi.ExternalAuthIdentityProviderCredentialsInput secrets = new ConnectApi.ExternalAuthIdentityProviderCredentialsInput();
secrets.credentials = new List<ConnectApi.ExternalAuthIdentityProviderCredentialInput>();
for (String name : new List<String>{ 'clientId', 'clientSecret' }) {
    ConnectApi.ExternalAuthIdentityProviderCredentialInput secret = new ConnectApi.ExternalAuthIdentityProviderCredentialInput();
    secret.credentialName = name;
    secret.credentialValue = 'sb-dummy';
    secrets.credentials.add(secret);
}
ConnectApi.NamedCredentials.createExternalAuthIdentityProviderCredentials('Sb_Ref501Idp', secrets);
// next transaction
ConnectApi.ExternalCredentialInput oauth = new ConnectApi.ExternalCredentialInput();
oauth.developerName = 'Sb_Ref501Oauth';
oauth.masterLabel = 'Sb_Ref501Oauth';
oauth.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.OAuth;
ConnectApi.ExternalCredentialParameterInput link = new ConnectApi.ExternalCredentialParameterInput();
link.parameterType = ConnectApi.ExternalCredentialParameterType.ExternalAuthIdentityProvider;
link.parameterName = 'ExternalAuthIdentityProvider';
link.parameterValue = 'Sb_Ref501Idp';
oauth.parameters = new List<ConnectApi.ExternalCredentialParameterInput>{ link };
oauth.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>();
ConnectApi.ExternalCredentialPrincipalInput oauthPrincipal1 = new ConnectApi.ExternalCredentialPrincipalInput();
oauthPrincipal1.principalName = 'Sb_RefNamed';
oauthPrincipal1.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
oauthPrincipal1.sequenceNumber = 1;
oauth.principals.add(oauthPrincipal1);
ConnectApi.ExternalCredentialPrincipalInput oauthPrincipal2 = new ConnectApi.ExternalCredentialPrincipalInput();
oauthPrincipal2.principalName = 'Sb_RefPerUser';
oauthPrincipal2.principalType = ConnectApi.CredentialPrincipalType.PerUserPrincipal;
oauthPrincipal2.sequenceNumber = 2;
oauth.principals.add(oauthPrincipal2);
ConnectApi.NamedCredentials.createExternalCredential(oauth);
// next transaction
PermissionSet granted = new PermissionSet(Name = 'Sb_Ref501', Label = 'Sb_Ref501');
insert granted;
List<SObject> access = new List<SObject>{ new ObjectPermissions(ParentId = granted.Id, SobjectType = 'UserExternalCredential', PermissionsRead = true, PermissionsCreate = true, PermissionsEdit = true, PermissionsDelete = true) };
for (String name : new List<String>{ 'Sb_Ref501Oauth' }) {
    for (ConnectApi.ExternalCredentialPrincipal principal : ConnectApi.NamedCredentials.getExternalCredential(name).principals) {
        access.add(new SetupEntityAccess(ParentId = granted.Id, SetupEntityId = principal.id));
    }
}
insert access;
insert new PermissionSetAssignment(AssigneeId = UserInfo.getUserId(), PermissionSetId = granted.Id);
// next transaction
void said(Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)'));
    if (e instanceof ConnectApi.ConnectApiException) System.debug(((ConnectApi.ConnectApiException) e).getErrorCode());
}
ConnectApi.CredentialInput cred(String externalName, String principal, String protocol) {
    ConnectApi.CredentialInput input = new ConnectApi.CredentialInput();
    input.externalCredential = externalName;
    input.principalName = principal;
    input.principalType = principal == 'Sb_RefPerUser' ? ConnectApi.CredentialPrincipalType.PerUserPrincipal : ConnectApi.CredentialPrincipalType.NamedPrincipal;
    if (protocol != null) input.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.valueOf(protocol);
    input.credentials = new Map<String, ConnectApi.CredentialValueInput>();
    return input;
}
void refresh(ConnectApi.CredentialInput input) {
    Integer statements = Limits.getDmlStatements();
    Integer rows = Limits.getDmlRows();
    try {
        System.debug(ConnectApi.NamedCredentials.createCredential(input, ConnectApi.CreateCredentialAction.Refresh).authenticationStatus);
    } catch (Exception e) {
        said(e);
    }
    System.debug((Limits.getDmlStatements() - statements) + ' statements, ' + (Limits.getDmlRows() - rows) + ' rows, ' + Limits.getCallouts() + ' callouts');
}
for (String principal : new List<String>{ 'Sb_RefNamed', 'Sb_RefPerUser' }) {
    System.debug(principal);
    System.debug(ConnectApi.NamedCredentials.getCredential('Sb_Ref501Oauth', principal, cred('Sb_Ref501Oauth', principal, 'OAuth').principalType));
    refresh(cred('Sb_Ref501Oauth', principal, 'OAuth'));
    refresh(cred('Sb_Ref501Oauth', principal, 'OAuth'));
    try {
        ConnectApi.Credential result = ConnectApi.NamedCredentials.createCredential(cred('Sb_Ref501Oauth', principal, 'OAuth'), ConnectApi.CreateCredentialAction.Refresh);
        System.debug(result);
        System.debug(JSON.serialize(result));
    } catch (Exception e) {
        said(e);
    }
    System.debug(ConnectApi.NamedCredentials.getCredential('Sb_Ref501Oauth', principal, cred('Sb_Ref501Oauth', principal, 'OAuth').principalType));
}
// next transaction
void said(Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)'));
    if (e instanceof ConnectApi.ConnectApiException) System.debug(((ConnectApi.ConnectApiException) e).getErrorCode());
}
ConnectApi.CredentialInput cred(String externalName, String principal, String protocol) {
    ConnectApi.CredentialInput input = new ConnectApi.CredentialInput();
    input.externalCredential = externalName;
    input.principalName = principal;
    input.principalType = principal == 'Sb_RefPerUser' ? ConnectApi.CredentialPrincipalType.PerUserPrincipal : ConnectApi.CredentialPrincipalType.NamedPrincipal;
    if (protocol != null) input.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.valueOf(protocol);
    input.credentials = new Map<String, ConnectApi.CredentialValueInput>();
    return input;
}
void refresh(ConnectApi.CredentialInput input) {
    Integer statements = Limits.getDmlStatements();
    Integer rows = Limits.getDmlRows();
    try {
        System.debug(ConnectApi.NamedCredentials.createCredential(input, ConnectApi.CreateCredentialAction.Refresh).authenticationStatus);
    } catch (Exception e) {
        said(e);
    }
    System.debug((Limits.getDmlStatements() - statements) + ' statements, ' + (Limits.getDmlRows() - rows) + ' rows, ' + Limits.getCallouts() + ' callouts');
}
for (String principal : new List<String>{ 'Sb_RefNamed', 'Sb_RefPerUser' }) {
    ConnectApi.OAuthCredentialAuthUrlInput url = new ConnectApi.OAuthCredentialAuthUrlInput();
    url.externalCredential = 'Sb_Ref501Oauth';
    url.principalName = principal;
    url.principalType = cred('Sb_Ref501Oauth', principal, 'OAuth').principalType;
    try {
        System.debug(ConnectApi.NamedCredentials.getOAuthCredentialAuthUrl(url).authenticationUrl != null);
    } catch (Exception e) {
        said(e);
    }
}
// next transaction
void said(Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)'));
    if (e instanceof ConnectApi.ConnectApiException) System.debug(((ConnectApi.ConnectApiException) e).getErrorCode());
}
ConnectApi.CredentialInput cred(String externalName, String principal, String protocol) {
    ConnectApi.CredentialInput input = new ConnectApi.CredentialInput();
    input.externalCredential = externalName;
    input.principalName = principal;
    input.principalType = principal == 'Sb_RefPerUser' ? ConnectApi.CredentialPrincipalType.PerUserPrincipal : ConnectApi.CredentialPrincipalType.NamedPrincipal;
    if (protocol != null) input.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.valueOf(protocol);
    input.credentials = new Map<String, ConnectApi.CredentialValueInput>();
    return input;
}
void refresh(ConnectApi.CredentialInput input) {
    Integer statements = Limits.getDmlStatements();
    Integer rows = Limits.getDmlRows();
    try {
        System.debug(ConnectApi.NamedCredentials.createCredential(input, ConnectApi.CreateCredentialAction.Refresh).authenticationStatus);
    } catch (Exception e) {
        said(e);
    }
    System.debug((Limits.getDmlStatements() - statements) + ' statements, ' + (Limits.getDmlRows() - rows) + ' rows, ' + Limits.getCallouts() + ' callouts');
}
refresh(cred('Sb_Ref501Oauth', 'Sb_RefNamed', 'OAuth'));
refresh(cred('Sb_Ref501Oauth', 'Sb_RefPerUser', 'OAuth'));
// next transaction
delete [SELECT Id FROM PermissionSetAssignment WHERE PermissionSet.Name = 'Sb_Ref501'];
delete [SELECT Id FROM PermissionSet WHERE Name LIKE 'Sb_Ref501%'];
ConnectApi.NamedCredentials.deleteExternalCredential('Sb_Ref501Oauth');
ConnectApi.NamedCredentials.deleteExternalAuthIdentityProvider('Sb_Ref501Idp');
