// The SetupEntityAccess rows of the permission sets that give principals, and what SetupEntityId is (card 170 Q29).
String masked(Object o) {
    if (o == null) return 'null';
    return String.valueOf(o).replaceAll('\\b(0[0-9A-Za-z]{2})[0-9A-Za-z]{15}\\b', '<$1:18>');
}
ConnectApi.ExternalCredential custom = ConnectApi.NamedCredentials.getExternalCredential('Sb_CredCustom');
ConnectApi.ExternalCredential ordered = ConnectApi.NamedCredentials.getExternalCredential('Sb_CredOrder');
Map<Id, String> principals = new Map<Id, String>();
for (ConnectApi.ExternalCredentialPrincipal p : custom.principals) principals.put(p.id, p.principalName);
for (ConnectApi.ExternalCredentialPrincipal p : ordered.principals) principals.put(p.id, p.principalName);
List<String> rows = new List<String>();
for (SetupEntityAccess a : [SELECT Parent.Name, Parent.Type, SetupEntityType, SetupEntityId FROM SetupEntityAccess WHERE Parent.Name LIKE 'Sb_Cred%']) {
    rows.add(a.Parent.Name + ' ' + a.Parent.Type + ' ' + a.SetupEntityType + ' ' + masked(a.SetupEntityId) + ' ' + principals.get(a.SetupEntityId));
}
rows.sort();
for (String row : rows) System.debug(row);
