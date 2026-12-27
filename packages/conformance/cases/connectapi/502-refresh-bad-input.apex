// What a refresh refuses: inputs that are null, unknown or of the wrong kind, which of two faults is named, and a null action.
ConnectApi.ExternalAuthIdentityProviderInput provider = new ConnectApi.ExternalAuthIdentityProviderInput();
provider.fullName = 'Sb_Ref502Idp';
provider.label = 'Sb_Ref502Idp';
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
ConnectApi.NamedCredentials.createExternalAuthIdentityProviderCredentials('Sb_Ref502Idp', secrets);
// next transaction
ConnectApi.ExternalCredentialInput oauth = new ConnectApi.ExternalCredentialInput();
oauth.developerName = 'Sb_Ref502Oauth';
oauth.masterLabel = 'Sb_Ref502Oauth';
oauth.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.OAuth;
ConnectApi.ExternalCredentialParameterInput link = new ConnectApi.ExternalCredentialParameterInput();
link.parameterType = ConnectApi.ExternalCredentialParameterType.ExternalAuthIdentityProvider;
link.parameterName = 'ExternalAuthIdentityProvider';
link.parameterValue = 'Sb_Ref502Idp';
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
PermissionSet granted = new PermissionSet(Name = 'Sb_Ref502', Label = 'Sb_Ref502');
insert granted;
List<SObject> access = new List<SObject>{ new ObjectPermissions(ParentId = granted.Id, SobjectType = 'UserExternalCredential', PermissionsRead = true, PermissionsCreate = true, PermissionsEdit = true, PermissionsDelete = true) };
for (String name : new List<String>{ 'Sb_Ref502Oauth' }) {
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
ConnectApi.CredentialInput input = cred('Sb_Ref502Oauth', 'Sb_RefNamed', 'OAuth');
input.credentials = null;
refresh(input);
refresh(cred('Sb_Ref502Oauth', 'Sb_Nope', 'OAuth'));
refresh(cred('Sb_Ref502Nope', 'Sb_RefNamed', 'OAuth'));
refresh(cred('Sb_Ref502Nope', 'Sb_Nope', 'OAuth'));
refresh(null);
refresh(new ConnectApi.CredentialInput());
refresh(cred(null, 'Sb_RefNamed', 'OAuth'));
refresh(cred('Sb_Ref502Oauth', null, 'OAuth'));
input = cred('Sb_Ref502Oauth', null, 'OAuth');
input.principalType = ConnectApi.CredentialPrincipalType.PerUserPrincipal;
refresh(input);
input = cred('Sb_Ref502Oauth', 'Sb_RefNamed', 'OAuth');
input.principalType = null;
refresh(input);
input.principalType = ConnectApi.CredentialPrincipalType.PerUserPrincipal;
refresh(input);
input.principalType = ConnectApi.CredentialPrincipalType.AwsStsPrincipal;
refresh(input);
refresh(cred('Sb_Ref502Oauth', 'Sb_RefNamed', null));
refresh(cred('Sb_Ref502Oauth', 'Sb_RefNamed', 'Custom'));
input = cred('Sb_Ref502Oauth', 'Sb_RefNamed', 'OAuth');
ConnectApi.CredentialValueInput value = new ConnectApi.CredentialValueInput();
input.credentials.put('token', value);
refresh(input);
value.value = 'sb-dummy';
value.encrypted = true;
refresh(input);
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
ConnectApi.CredentialInput input = cred('Sb_Ref502Oauth', 'Sb_Nope', 'OAuth');
input.credentials = null;
refresh(input);
input = cred('Sb_Ref502Nope', 'Sb_RefNamed', 'OAuth');
input.credentials = null;
refresh(input);
input = cred('Sb_Ref502Oauth', 'Sb_RefNamed', 'Custom');
input.credentials = null;
refresh(input);
refresh(cred('Sb_Ref502Oauth', 'Sb_Nope', 'Custom'));
for (ConnectApi.CredentialInput given : new List<ConnectApi.CredentialInput>{ cred('Sb_Ref502Oauth', 'Sb_RefNamed', 'OAuth'), null }) {
    try {
        System.debug(ConnectApi.NamedCredentials.createCredential(given, null));
    } catch (Exception e) {
        said(e);
    }
}
// next transaction
delete [SELECT Id FROM PermissionSetAssignment WHERE PermissionSet.Name = 'Sb_Ref502'];
delete [SELECT Id FROM PermissionSet WHERE Name LIKE 'Sb_Ref502%'];
ConnectApi.NamedCredentials.deleteExternalCredential('Sb_Ref502Oauth');
ConnectApi.NamedCredentials.deleteExternalAuthIdentityProvider('Sb_Ref502Idp');
