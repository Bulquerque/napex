// Key prefix and length of each id, and whether two reads give the same ids (card 170 Q27).
String masked(Object o) {
    if (o == null) return 'null';
    return String.valueOf(o).replaceAll('\\b(0[0-9A-Za-z]{2})[0-9A-Za-z]{15}\\b', '<$1:18>');
}
ConnectApi.ExternalCredential e = ConnectApi.NamedCredentials.getExternalCredential('Sb_CredOrder');
ConnectApi.NamedCredential c = ConnectApi.NamedCredentials.getNamedCredential('Sb_NamedOrder');
for (String id : new List<String>{ e.id, e.principals[0].id, e.parameters[0].id, e.customHeaders[0].id, c.id, c.customHeaders[0].id }) {
    System.debug(masked(id));
}
ConnectApi.ExternalCredential again = ConnectApi.NamedCredentials.getExternalCredential('Sb_CredOrder');
System.debug(again.id == e.id);
System.debug(again.principals[0].id == e.principals[0].id);
System.debug(again.parameters[0].id == e.parameters[0].id);
System.debug(again.customHeaders[0].id == e.customHeaders[0].id);
System.debug(again == e);
System.debug(again === e);
System.debug(ConnectApi.NamedCredentials.getNamedCredential('Sb_NamedOrder') == c);
System.debug([SELECT Id FROM NamedCredential WHERE DeveloperName = 'Sb_NamedOrder'].Id == c.id);
