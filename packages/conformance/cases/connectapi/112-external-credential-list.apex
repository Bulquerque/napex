// getExternalCredentials lists the fixtures in which order, and each entry equals what getExternalCredential gives (card 170 Q26).
ConnectApi.ExternalCredentialList listed = ConnectApi.NamedCredentials.getExternalCredentials();
for (ConnectApi.ExternalCredential e : listed.externalCredentials) {
    if (e.developerName.startsWith('Sb_Cred')) {
        ConnectApi.ExternalCredential one = ConnectApi.NamedCredentials.getExternalCredential(e.developerName);
        System.debug(e.developerName + ' ' + (e == one) + ' ' + e.equals(one) + ' ' + (String.valueOf(e) == String.valueOf(one)));
    }
}
System.debug(listed.getBuildVersion());
