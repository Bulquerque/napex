public with sharing class Sb_Run218Writes {
    public static void write(String name) {
        ConnectApi.ExternalCredentialPrincipalInput principal = new ConnectApi.ExternalCredentialPrincipalInput();
        principal.principalName = 'Sb_P1';
        principal.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
        principal.sequenceNumber = 1;
        ConnectApi.ExternalCredentialInput external = new ConnectApi.ExternalCredentialInput();
        external.developerName = name;
        external.masterLabel = name + ' label';
        external.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Custom;
        external.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>{ principal };
        ConnectApi.NamedCredentials.createExternalCredential(external);
        ConnectApi.NamedCredentialCalloutOptionsInput options = new ConnectApi.NamedCredentialCalloutOptionsInput();
        options.allowMergeFieldsInBody = false;
        options.allowMergeFieldsInHeader = false;
        options.generateAuthorizationHeader = true;
        ConnectApi.ExternalCredentialInput reference = new ConnectApi.ExternalCredentialInput();
        reference.developerName = name;
        ConnectApi.NamedCredentialInput named = new ConnectApi.NamedCredentialInput();
        named.developerName = name;
        named.masterLabel = name + ' label';
        named.type = ConnectApi.NamedCredentialType.SecuredEndpoint;
        named.calloutUrl = 'https://api.example.com';
        named.calloutOptions = options;
        named.externalCredentials = new List<ConnectApi.ExternalCredentialInput>{ reference };
        ConnectApi.NamedCredentials.createNamedCredential(named);
        external.masterLabel = name + ' changed';
        ConnectApi.NamedCredentials.updateExternalCredential(name, external);
    }
    public static void remove(String name) {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
    }
}
