// Refreshing a Custom and a Basic credential, with and without a stored value, and the same call with a null action.
ConnectApi.ExternalCredentialInput custom = new ConnectApi.ExternalCredentialInput();
custom.developerName = 'Sb_Ref503Custom';
custom.masterLabel = 'Sb_Ref503Custom';
custom.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Custom;
custom.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>();
ConnectApi.ExternalCredentialPrincipalInput customPrincipal1 = new ConnectApi.ExternalCredentialPrincipalInput();
customPrincipal1.principalName = 'Sb_RefNamed';
customPrincipal1.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
customPrincipal1.sequenceNumber = 1;
custom.principals.add(customPrincipal1);
ConnectApi.NamedCredentials.createExternalCredential(custom);
ConnectApi.ExternalCredentialInput basic = new ConnectApi.ExternalCredentialInput();
basic.developerName = 'Sb_Ref503Basic';
basic.masterLabel = 'Sb_Ref503Basic';
basic.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Basic;
basic.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>();
ConnectApi.ExternalCredentialPrincipalInput basicPrincipal1 = new ConnectApi.ExternalCredentialPrincipalInput();
basicPrincipal1.principalName = 'Sb_RefNamed';
basicPrincipal1.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
basicPrincipal1.sequenceNumber = 1;
basic.principals.add(basicPrincipal1);
ConnectApi.NamedCredentials.createExternalCredential(basic);
// next transaction
PermissionSet granted = new PermissionSet(Name = 'Sb_Ref503', Label = 'Sb_Ref503');
insert granted;
List<SObject> access = new List<SObject>{ new ObjectPermissions(ParentId = granted.Id, SobjectType = 'UserExternalCredential', PermissionsRead = true, PermissionsCreate = true, PermissionsEdit = true, PermissionsDelete = true) };
for (String name : new List<String>{ 'Sb_Ref503Custom', 'Sb_Ref503Basic' }) {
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
void show(String externalName) {
    try {
        ConnectApi.Credential result = ConnectApi.NamedCredentials.getCredential(externalName, 'Sb_RefNamed', ConnectApi.CredentialPrincipalType.NamedPrincipal);
        System.debug(result.authenticationStatus);
        List<String> names = new List<String>(result.credentials.keySet());
        names.sort();
        for (String name : names) {
            ConnectApi.CredentialValue value = result.credentials.get(name);
            System.debug(name + ' encrypted=' + value.encrypted + ' revision=' + value.revision + ' value=' + value.value);
        }
    } catch (Exception e) {
        said(e);
    }
}
ConnectApi.CredentialValueInput value(String text, Boolean encrypted) {
    ConnectApi.CredentialValueInput input = new ConnectApi.CredentialValueInput();
    input.value = text;
    input.encrypted = encrypted;
    return input;
}
for (String protocol : new List<String>{ 'Custom', 'Basic' }) {
    String externalName = 'Sb_Ref503' + protocol;
    System.debug(protocol);
    refresh(cred(externalName, 'Sb_RefNamed', protocol));
    refresh(cred(externalName, 'Sb_RefNamed', null));
    show(externalName);
    ConnectApi.CredentialInput input = cred(externalName, 'Sb_RefNamed', protocol);
    if (protocol == 'Basic') {
        input.credentials.put('username', value('sb-user', false));
        input.credentials.put('password', value('sb-dummy', true));
    } else {
        input.credentials.put('token', value('sb-dummy', true));
    }
    try {
        System.debug(ConnectApi.NamedCredentials.createCredential(input, null).authenticationStatus);
    } catch (Exception e) {
        said(e);
    }
    show(externalName);
    refresh(cred(externalName, 'Sb_RefNamed', protocol));
    show(externalName);
    input.credentials.clear();
    input.credentials.put('other', value('sb-other', true));
    try {
        ConnectApi.Credential result = ConnectApi.NamedCredentials.createCredential(input, ConnectApi.CreateCredentialAction.Refresh);
        System.debug(result.authenticationStatus);
        System.debug(new List<String>(result.credentials.keySet()));
    } catch (Exception e) {
        said(e);
    }
    show(externalName);
}
// next transaction
delete [SELECT Id FROM PermissionSetAssignment WHERE PermissionSet.Name = 'Sb_Ref503'];
delete [SELECT Id FROM PermissionSet WHERE Name LIKE 'Sb_Ref503%'];
ConnectApi.NamedCredentials.deleteExternalCredential('Sb_Ref503Custom');
ConnectApi.NamedCredentials.deleteExternalCredential('Sb_Ref503Basic');
