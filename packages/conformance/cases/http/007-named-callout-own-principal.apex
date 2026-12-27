// A principal the running user may use, first without a stored value and then with one (card 175 Q91, Q94).
ConnectApi.ExternalCredentialPrincipalInput principal = new ConnectApi.ExternalCredentialPrincipalInput();
principal.principalName = 'Sb_CoUser';
principal.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
principal.sequenceNumber = 1;
ConnectApi.ExternalCredentialInput external = new ConnectApi.ExternalCredentialInput();
external.developerName = 'Sb_CoExternal';
external.masterLabel = 'Sb_CoExternal';
external.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Basic;
external.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>{ principal };
ConnectApi.NamedCredentials.createExternalCredential(external);
ConnectApi.ExternalCredentialInput linked = new ConnectApi.ExternalCredentialInput();
linked.developerName = 'Sb_CoExternal';
ConnectApi.NamedCredentialInput named = new ConnectApi.NamedCredentialInput();
named.developerName = 'Sb_CoNamed';
named.masterLabel = 'Sb_CoNamed';
named.type = ConnectApi.NamedCredentialType.SecuredEndpoint;
named.calloutUrl = 'https://own.example.com';
ConnectApi.NamedCredentialCalloutOptionsInput options = new ConnectApi.NamedCredentialCalloutOptionsInput();
options.allowMergeFieldsInBody = false;
options.allowMergeFieldsInHeader = false;
options.generateAuthorizationHeader = true;
named.calloutOptions = options;
named.externalCredentials = new List<ConnectApi.ExternalCredentialInput>{ linked };
ConnectApi.NamedCredentials.createNamedCredential(named);
// next transaction
insert new PermissionSet(Name = 'Sb_CoAccess', Label = 'Sb CoAccess');
// next transaction
Id parent = [SELECT Id FROM PermissionSet WHERE Name = 'Sb_CoAccess'].Id;
for (ConnectApi.ExternalCredentialPrincipal p : ConnectApi.NamedCredentials.getExternalCredential('Sb_CoExternal').principals) {
    insert new SetupEntityAccess(ParentId = parent, SetupEntityId = p.id);
}
insert new PermissionSetAssignment(AssigneeId = UserInfo.getUserId(), PermissionSetId = parent);
// next transaction
HttpRequest request = new HttpRequest();
request.setEndpoint('callout:Sb_CoNamed/path');
request.setMethod('GET');
try {
    new Http().send(request);
    System.debug('sent to the host');
} catch (Exception e) {
    System.debug(e.getMessage().containsIgnoreCase('proxy') ? e.getTypeName() + ', sent to the host' : e.getTypeName() + ' ' + e.getMessage());
}
System.debug(Limits.getCallouts());
// next transaction
ConnectApi.CredentialValueInput name = new ConnectApi.CredentialValueInput();
name.value = 'sb-dummy';
name.encrypted = false;
ConnectApi.CredentialValueInput password = new ConnectApi.CredentialValueInput();
password.value = 'sb-dummy';
password.encrypted = true;
ConnectApi.CredentialInput input = new ConnectApi.CredentialInput();
input.externalCredential = 'Sb_CoExternal';
input.principalName = 'Sb_CoUser';
input.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
input.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Basic;
input.credentials = new Map<String, ConnectApi.CredentialValueInput>{ 'username' => name, 'password' => password };
ConnectApi.NamedCredentials.createCredential(input);
// next transaction
HttpRequest request = new HttpRequest();
request.setEndpoint('callout:Sb_CoNamed/path');
request.setMethod('GET');
try {
    new Http().send(request);
    System.debug('sent to the host');
} catch (Exception e) {
    System.debug(e.getMessage().containsIgnoreCase('proxy') ? e.getTypeName() + ', sent to the host' : e.getTypeName() + ' ' + e.getMessage());
}
System.debug(Limits.getCallouts());
// next transaction
delete [SELECT Id FROM PermissionSetAssignment WHERE PermissionSet.Name = 'Sb_CoAccess'];
delete [SELECT Id FROM PermissionSet WHERE Name = 'Sb_CoAccess'];
// next transaction
ConnectApi.NamedCredentials.deleteNamedCredential('Sb_CoNamed');
ConnectApi.NamedCredentials.deleteExternalCredential('Sb_CoExternal');
