// Rolling back to a savepoint set before a refresh that worked, one that was refused and one of a protocol without tokens, and to a savepoint set after it.
ConnectApi.ExternalAuthIdentityProviderInput provider = new ConnectApi.ExternalAuthIdentityProviderInput();
provider.fullName = 'Sb_Ref505Idp';
provider.label = 'Sb_Ref505Idp';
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
ConnectApi.NamedCredentials.createExternalAuthIdentityProviderCredentials('Sb_Ref505Idp', secrets);
// next transaction
ConnectApi.ExternalCredentialInput oauth = new ConnectApi.ExternalCredentialInput();
oauth.developerName = 'Sb_Ref505Oauth';
oauth.masterLabel = 'Sb_Ref505Oauth';
oauth.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.OAuth;
ConnectApi.ExternalCredentialParameterInput link = new ConnectApi.ExternalCredentialParameterInput();
link.parameterType = ConnectApi.ExternalCredentialParameterType.ExternalAuthIdentityProvider;
link.parameterName = 'ExternalAuthIdentityProvider';
link.parameterValue = 'Sb_Ref505Idp';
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
custom.developerName = 'Sb_Ref505Custom';
custom.masterLabel = 'Sb_Ref505Custom';
custom.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Custom;
custom.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>();
ConnectApi.ExternalCredentialPrincipalInput customPrincipal1 = new ConnectApi.ExternalCredentialPrincipalInput();
customPrincipal1.principalName = 'Sb_RefNamed';
customPrincipal1.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
customPrincipal1.sequenceNumber = 1;
custom.principals.add(customPrincipal1);
ConnectApi.NamedCredentials.createExternalCredential(custom);
// next transaction
PermissionSet granted = new PermissionSet(Name = 'Sb_Ref505', Label = 'Sb_Ref505');
insert granted;
List<SObject> access = new List<SObject>{ new ObjectPermissions(ParentId = granted.Id, SobjectType = 'UserExternalCredential', PermissionsRead = true, PermissionsCreate = true, PermissionsEdit = true, PermissionsDelete = true) };
for (String name : new List<String>{ 'Sb_Ref505Oauth', 'Sb_Ref505Custom' }) {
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
Savepoint before = Database.setSavepoint();
refresh(cred('Sb_Ref505Oauth', 'Sb_RefNamed', 'OAuth'));
insert new Account(Name = 'Sb_Ref505');
try {
    Database.rollback(before);
    System.debug('rolled back');
} catch (Exception e) {
    said(e);
}
System.debug([SELECT COUNT() FROM Account WHERE Name = 'Sb_Ref505']);
delete [SELECT Id FROM Account WHERE Name = 'Sb_Ref505'];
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
Savepoint before = Database.setSavepoint();
refresh(cred('Sb_Ref505Oauth', 'Sb_RefPerUser', 'OAuth'));
insert new Account(Name = 'Sb_Ref505');
try {
    Database.rollback(before);
    System.debug('rolled back');
} catch (Exception e) {
    said(e);
}
System.debug([SELECT COUNT() FROM Account WHERE Name = 'Sb_Ref505']);
delete [SELECT Id FROM Account WHERE Name = 'Sb_Ref505'];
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
Savepoint before = Database.setSavepoint();
refresh(cred('Sb_Ref505Oauth', 'Sb_Nope', 'OAuth'));
insert new Account(Name = 'Sb_Ref505');
try {
    Database.rollback(before);
    System.debug('rolled back');
} catch (Exception e) {
    said(e);
}
System.debug([SELECT COUNT() FROM Account WHERE Name = 'Sb_Ref505']);
delete [SELECT Id FROM Account WHERE Name = 'Sb_Ref505'];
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
Savepoint before = Database.setSavepoint();
refresh(cred('Sb_Ref505Custom', 'Sb_RefNamed', 'Custom'));
insert new Account(Name = 'Sb_Ref505');
try {
    Database.rollback(before);
    System.debug('rolled back');
} catch (Exception e) {
    said(e);
}
System.debug([SELECT COUNT() FROM Account WHERE Name = 'Sb_Ref505']);
delete [SELECT Id FROM Account WHERE Name = 'Sb_Ref505'];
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
refresh(cred('Sb_Ref505Oauth', 'Sb_RefNamed', 'OAuth'));
Savepoint before = Database.setSavepoint();

insert new Account(Name = 'Sb_Ref505');
try {
    Database.rollback(before);
    System.debug('rolled back');
} catch (Exception e) {
    said(e);
}
System.debug([SELECT COUNT() FROM Account WHERE Name = 'Sb_Ref505']);
delete [SELECT Id FROM Account WHERE Name = 'Sb_Ref505'];
// next transaction
delete [SELECT Id FROM PermissionSetAssignment WHERE PermissionSet.Name = 'Sb_Ref505'];
delete [SELECT Id FROM PermissionSet WHERE Name LIKE 'Sb_Ref505%'];
ConnectApi.NamedCredentials.deleteExternalCredential('Sb_Ref505Oauth');
ConnectApi.NamedCredentials.deleteExternalCredential('Sb_Ref505Custom');
ConnectApi.NamedCredentials.deleteExternalAuthIdentityProvider('Sb_Ref505Idp');
