public with sharing class Sb_Run221Future {
    @future
    public static void run(String name, String steps) {
        ConnectApi.ExternalCredentialInput external = new ConnectApi.ExternalCredentialInput();
        external.developerName = name;
        external.masterLabel = name + ' label';
        external.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Custom;
        if (steps == 'create, catch') {
            try {
                ConnectApi.NamedCredentials.createExternalCredential(external);
            } catch (Exception e) {
                return;
            }
        } else {
            ConnectApi.NamedCredentials.createExternalCredential(external);
        }
        if (steps == 'create, read') {
            ConnectApi.NamedCredentials.getExternalCredential(name);
        } else if (steps == 'create, update') {
            external.masterLabel = name + ' changed';
            ConnectApi.NamedCredentials.updateExternalCredential(name, external);
        } else if (steps == 'create, delete') {
            ConnectApi.NamedCredentials.deleteExternalCredential(name);
        }
    }
}
