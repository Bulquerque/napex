// A refresh after DML in the same transaction, on records and on setup objects, and what still works after a refresh: DML of both kinds and a callout.
ConnectApi.ExternalAuthIdentityProviderInput provider = new ConnectApi.ExternalAuthIdentityProviderInput();
provider.fullName = 'Sb_Ref504Idp';
provider.label = 'Sb_Ref504Idp';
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
ConnectApi.NamedCredentials.createExternalAuthIdentityProviderCredentials('Sb_Ref504Idp', secrets);
// next transaction
ConnectApi.ExternalCredentialInput oauth = new ConnectApi.ExternalCredentialInput();
oauth.developerName = 'Sb_Ref504Oauth';
oauth.masterLabel = 'Sb_Ref504Oauth';
oauth.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.OAuth;
ConnectApi.ExternalCredentialParameterInput link = new ConnectApi.ExternalCredentialParameterInput();
link.parameterType = ConnectApi.ExternalCredentialParameterType.ExternalAuthIdentityProvider;
link.parameterName = 'ExternalAuthIdentityProvider';
link.parameterValue = 'Sb_Ref504Idp';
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
ConnectApi.ExternalCredentialInput custom = new ConnectApi.ExternalCredentialInput();
custom.developerName = 'Sb_Ref504Custom';
custom.masterLabel = 'Sb_Ref504Custom';
custom.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Custom;
custom.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>();
ConnectApi.ExternalCredentialPrincipalInput customPrincipal1 = new ConnectApi.ExternalCredentialPrincipalInput();
customPrincipal1.principalName = 'Sb_RefNamed';
customPrincipal1.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
customPrincipal1.sequenceNumber = 1;
custom.principals.add(customPrincipal1);
ConnectApi.NamedCredentials.createExternalCredential(custom);
ConnectApi.ExternalCredentialInput basic = new ConnectApi.ExternalCredentialInput();
basic.developerName = 'Sb_Ref504Basic';
basic.masterLabel = 'Sb_Ref504Basic';
basic.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Basic;
basic.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>();
ConnectApi.ExternalCredentialPrincipalInput basicPrincipal1 = new ConnectApi.ExternalCredentialPrincipalInput();
basicPrincipal1.principalName = 'Sb_RefNamed';
basicPrincipal1.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
basicPrincipal1.sequenceNumber = 1;
basic.principals.add(basicPrincipal1);
ConnectApi.NamedCredentials.createExternalCredential(basic);
// next transaction
PermissionSet granted = new PermissionSet(Name = 'Sb_Ref504', Label = 'Sb_Ref504');
insert granted;
List<SObject> access = new List<SObject>{ new ObjectPermissions(ParentId = granted.Id, SobjectType = 'UserExternalCredential', PermissionsRead = true, PermissionsCreate = true, PermissionsEdit = true, PermissionsDelete = true) };
for (String name : new List<String>{ 'Sb_Ref504Oauth', 'Sb_Ref504Custom', 'Sb_Ref504Basic' }) {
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
ConnectApi.ExternalCredentialInput link = new ConnectApi.ExternalCredentialInput();
link.developerName = 'Sb_Ref504Custom';
ConnectApi.NamedCredentialInput endpoint = new ConnectApi.NamedCredentialInput();
endpoint.developerName = 'Sb_Ref504Endpoint';
endpoint.masterLabel = 'Sb_Ref504Endpoint';
endpoint.type = ConnectApi.NamedCredentialType.SecuredEndpoint;
endpoint.calloutUrl = 'https://example.com';
endpoint.calloutOptions = new ConnectApi.NamedCredentialCalloutOptionsInput();
endpoint.calloutOptions.allowMergeFieldsInBody = false;
endpoint.calloutOptions.allowMergeFieldsInHeader = false;
endpoint.calloutOptions.generateAuthorizationHeader = true;
endpoint.externalCredentials = new List<ConnectApi.ExternalCredentialInput>{ link };
ConnectApi.NamedCredentials.createNamedCredential(endpoint);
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
insert new Account(Name = 'Sb_Ref504');
refresh(cred('Sb_Ref504Oauth', 'Sb_RefNamed', 'OAuth'));
refresh(cred('Sb_Ref504Oauth', 'Sb_RefPerUser', 'OAuth'));
refresh(cred('Sb_Ref504Oauth', 'Sb_Nope', 'OAuth'));
refresh(cred('Sb_Ref504Custom', 'Sb_RefNamed', 'Custom'));
refresh(cred('Sb_Ref504Basic', 'Sb_RefNamed', 'Basic'));
System.debug([SELECT COUNT() FROM Account WHERE Name = 'Sb_Ref504']);
delete [SELECT Id FROM Account WHERE Name = 'Sb_Ref504'];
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
refresh(cred('Sb_Ref504Oauth', 'Sb_RefNamed', 'OAuth'));
insert new Account(Name = 'Sb_Ref504');
System.debug([SELECT COUNT() FROM Account WHERE Name = 'Sb_Ref504']);
delete [SELECT Id FROM Account WHERE Name = 'Sb_Ref504'];
refresh(cred('Sb_Ref504Oauth', 'Sb_RefNamed', 'OAuth'));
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
insert new PermissionSet(Name = 'Sb_Ref504Before', Label = 'Sb_Ref504Before');
refresh(cred('Sb_Ref504Oauth', 'Sb_RefNamed', 'OAuth'));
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
refresh(cred('Sb_Ref504Oauth', 'Sb_RefNamed', 'OAuth'));
try {
    insert new PermissionSet(Name = 'Sb_Ref504After', Label = 'Sb_Ref504After');
    System.debug('setup insert worked');
} catch (Exception e) {
    said(e);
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
void callout() {
    HttpRequest request = new HttpRequest();
    request.setEndpoint('callout:Sb_Ref504Endpoint');
    request.setMethod('GET');
    try {
        new Http().send(request);
        System.debug('sent');
    } catch (Exception e) {
        said(e);
    }
}
refresh(cred('Sb_Ref504Oauth', 'Sb_RefNamed', 'OAuth'));
callout();
refresh(cred('Sb_Ref504Custom', 'Sb_RefNamed', 'Custom'));
callout();
refresh(cred('Sb_Ref504Oauth', 'Sb_RefNamed', 'OAuth'));
insert new Account(Name = 'Sb_Ref504');
callout();
delete [SELECT Id FROM Account WHERE Name = 'Sb_Ref504'];
// next transaction
delete [SELECT Id FROM PermissionSetAssignment WHERE PermissionSet.Name = 'Sb_Ref504'];
delete [SELECT Id FROM PermissionSet WHERE Name LIKE 'Sb_Ref504%'];
ConnectApi.NamedCredentials.deleteNamedCredential('Sb_Ref504Endpoint');
ConnectApi.NamedCredentials.deleteExternalCredential('Sb_Ref504Oauth');
ConnectApi.NamedCredentials.deleteExternalCredential('Sb_Ref504Custom');
ConnectApi.NamedCredentials.deleteExternalCredential('Sb_Ref504Basic');
ConnectApi.NamedCredentials.deleteExternalAuthIdentityProvider('Sb_Ref504Idp');
