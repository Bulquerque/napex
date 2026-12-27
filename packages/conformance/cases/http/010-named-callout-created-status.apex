// Whether a named credential made without a callout status may be called, and after it is enabled (card 175 Q101).
ConnectApi.ExternalCredentialInput external = new ConnectApi.ExternalCredentialInput();
external.developerName = 'Sb_CoStatusExt';
external.masterLabel = 'Sb_CoStatusExt';
external.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Custom;
ConnectApi.NamedCredentials.createExternalCredential(external);
ConnectApi.ExternalCredentialInput linked = new ConnectApi.ExternalCredentialInput();
linked.developerName = 'Sb_CoStatusExt';
ConnectApi.NamedCredentialCalloutOptionsInput options = new ConnectApi.NamedCredentialCalloutOptionsInput();
options.allowMergeFieldsInBody = false;
options.allowMergeFieldsInHeader = false;
options.generateAuthorizationHeader = true;
ConnectApi.NamedCredentialInput named = new ConnectApi.NamedCredentialInput();
named.developerName = 'Sb_CoStatus';
named.masterLabel = 'Sb_CoStatus';
named.type = ConnectApi.NamedCredentialType.SecuredEndpoint;
named.calloutUrl = 'https://status.example.com';
named.calloutOptions = options;
named.externalCredentials = new List<ConnectApi.ExternalCredentialInput>{ linked };
System.debug(ConnectApi.NamedCredentials.createNamedCredential(named).calloutStatus);
// next transaction
System.debug(ConnectApi.NamedCredentials.getNamedCredential('Sb_CoStatus').calloutStatus);
void call(String endpoint) {
    HttpRequest request = new HttpRequest();
    request.setEndpoint(endpoint);
    request.setMethod('GET');
    System.debug(request.getEndpoint());
    try {
        HttpResponse response = new Http().send(request);
        System.debug('sent to the host');
    } catch (Exception e) {
        System.debug(e.getMessage().containsIgnoreCase('proxy') ? e.getTypeName() + ', sent to the host' : e.getTypeName() + ' ' + e.getMessage());
    }
    System.debug(Limits.getCallouts());
}
call('callout:Sb_CoStatus/path');
// next transaction
ConnectApi.NamedCredentials.deleteNamedCredential('Sb_CoStatus');
ConnectApi.NamedCredentials.deleteExternalCredential('Sb_CoStatusExt');
// next transaction
ConnectApi.ExternalCredentialInput linked = new ConnectApi.ExternalCredentialInput();
linked.developerName = 'Sb_CredCustom';
ConnectApi.NamedCredentialCalloutOptionsInput options = new ConnectApi.NamedCredentialCalloutOptionsInput();
options.allowMergeFieldsInBody = true;
options.allowMergeFieldsInHeader = true;
options.generateAuthorizationHeader = false;
ConnectApi.NamedCredentialInput changed = new ConnectApi.NamedCredentialInput();
changed.developerName = 'Sb_NamedFull';
changed.masterLabel = 'Sb NamedFull';
changed.type = ConnectApi.NamedCredentialType.SecuredEndpoint;
changed.calloutUrl = 'https://full.example.com/api';
changed.calloutOptions = options;
changed.externalCredentials = new List<ConnectApi.ExternalCredentialInput>{ linked };
System.debug(ConnectApi.NamedCredentials.getNamedCredential('Sb_NamedFull').calloutStatus);
Savepoint before = Database.setSavepoint();
System.debug(ConnectApi.NamedCredentials.updateNamedCredential('Sb_NamedFull', changed).calloutStatus);
Database.rollback(before);
