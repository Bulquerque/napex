// Whether a profile can give a principal, and what principalAccess shows for it (card 170 Q22).
String masked(Object o) {
    if (o == null) return 'null';
    return String.valueOf(o).replaceAll('\\b(0[0-9A-Za-z]{2})[0-9A-Za-z]{15}\\b', '<$1:18>');
}
ConnectApi.ExternalCredential e = ConnectApi.NamedCredentials.getExternalCredential('Sb_CredOrder');
PermissionSet owned = [SELECT Id FROM PermissionSet WHERE IsOwnedByProfile = true AND Profile.Name = 'Standard User'];
try {
    insert new SetupEntityAccess(ParentId = owned.Id, SetupEntityId = e.principals[0].id);
    ConnectApi.ExternalCredential after = ConnectApi.NamedCredentials.getExternalCredential('Sb_CredOrder');
    List<String> lines = new List<String>();
    for (ConnectApi.ExternalCredentialPrincipalAccess access : after.principals[0].principalAccess) {
        lines.add(access.developerName + ' ' + access.type + ' ' + masked(access.id));
    }
    lines.sort();
    System.debug(String.join(lines, '\n'));
    delete [SELECT Id FROM SetupEntityAccess WHERE ParentId = :owned.Id AND SetupEntityId = :e.principals[0].id];
    System.debug(ConnectApi.NamedCredentials.getExternalCredential('Sb_CredOrder').principals[0].principalAccess.size());
} catch (Exception ex) {
    System.debug(ex.getTypeName() + ' ' + ex.getMessage());
}
