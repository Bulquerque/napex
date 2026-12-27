// getNamedCredential on Sb_NamedOrder, property by property, ids as prefix and length (card 170 Q18, Q19, Q21).
String masked(Object o) {
    if (o == null) return 'null';
    return String.valueOf(o).replaceAll('\\b(0[0-9A-Za-z]{2})[0-9A-Za-z]{15}\\b', '<$1:18>');
}
ConnectApi.NamedCredential c = ConnectApi.NamedCredentials.getNamedCredential('Sb_NamedOrder');
for (Object value : new List<Object>{ c.developerName, c.masterLabel, c.type, c.url, c.calloutUrl, c.calloutStatus, c.calloutOptions, c.description, c.createdByNamespace, c.networkConnection, c.id, c.parameters, c.customHeaders }) {
    System.debug(masked(value));
}
System.debug(c.externalCredentials.size());
for (ConnectApi.ExternalCredential e : c.externalCredentials) {
    System.debug(masked(e));
}
