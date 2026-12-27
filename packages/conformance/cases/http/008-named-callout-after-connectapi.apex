// A callout after a ConnectApi read and after a write, in anonymous Apex (card 175 Q92, Q94).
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
ConnectApi.NamedCredentials.getNamedCredential('Sb_NamedFull');
call('callout:Sb_NamedBare/path');
// next transaction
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
ConnectApi.ExternalCredentialInput external = new ConnectApi.ExternalCredentialInput();
external.developerName = 'Sb_CoWritten';
external.masterLabel = 'Sb_CoWritten';
external.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Custom;
ConnectApi.NamedCredentials.createExternalCredential(external);
call('callout:Sb_NamedBare/path');
call('callout:Sb_Missing/path');
ConnectApi.NamedCredentials.deleteExternalCredential('Sb_CoWritten');
