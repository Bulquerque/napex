// getExternalCredential on Sb_CredCustom, property by property, with its parameters, headers, principals and related named credentials (card 170 Q19-Q23).
String masked(Object o) {
    if (o == null) return 'null';
    return String.valueOf(o).replaceAll('\\b(0[0-9A-Za-z]{2})[0-9A-Za-z]{15}\\b', '<$1:18>');
}
ConnectApi.ExternalCredential e = ConnectApi.NamedCredentials.getExternalCredential('Sb_CredCustom');
for (Object value : new List<Object>{ e.developerName, e.masterLabel, e.authenticationProtocol, e.authenticationProtocolVariant, e.authenticationStatus, e.createdByNamespace, e.url, e.id, e.parameters, e.customHeaders }) {
    System.debug(masked(value));
}
System.debug(e.principals.size());
for (ConnectApi.ExternalCredentialPrincipal p : e.principals) {
    System.debug(masked(new List<Object>{ p.principalName, p.principalType, p.sequenceNumber, p.authenticationStatus, p.id, p.parameters }));
    List<String> access = new List<String>();
    for (ConnectApi.ExternalCredentialPrincipalAccess a : p.principalAccess) {
        access.add(masked(a));
    }
    access.sort();
    System.debug(access);
}
System.debug(e.relatedNamedCredentials.size());
for (ConnectApi.NamedCredential c : e.relatedNamedCredentials) {
    System.debug(masked(c));
}
