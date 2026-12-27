// Inserting and deleting SetupEntityAccess for a principal: the fields, the errors and principalAccess afterwards (card 173 Q73).
String say(Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    return e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>') + code;
}
void make(String name, ConnectApi.CredentialAuthenticationProtocol protocol, ConnectApi.CredentialAuthenticationProtocolVariant variant, List<String> principals, Map<String, String> parameters) {
    ConnectApi.ExternalCredentialInput i = new ConnectApi.ExternalCredentialInput();
    i.developerName = name;
    i.masterLabel = name;
    i.authenticationProtocol = protocol;
    i.authenticationProtocolVariant = variant;
    i.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>();
    for (String principal : principals) {
        ConnectApi.ExternalCredentialPrincipalInput p = new ConnectApi.ExternalCredentialPrincipalInput();
        p.principalName = principal;
        p.principalType = principal.startsWith('Sb_Each') ? ConnectApi.CredentialPrincipalType.PerUserPrincipal : ConnectApi.CredentialPrincipalType.NamedPrincipal;
        p.sequenceNumber = i.principals.size() + 1;
        i.principals.add(p);
    }
    i.parameters = new List<ConnectApi.ExternalCredentialParameterInput>();
    for (String key : parameters.keySet()) {
        ConnectApi.ExternalCredentialParameterInput x = new ConnectApi.ExternalCredentialParameterInput();
        x.parameterType = ConnectApi.ExternalCredentialParameterType.valueOf(key.substringBefore(':'));
        x.parameterName = key.substringAfter(':');
        x.parameterValue = parameters.get(key);
        i.parameters.add(x);
    }
    try {
        ConnectApi.NamedCredentials.createExternalCredential(i);
    } catch (Exception e) {
        System.debug('make ' + name + ' ' + say(e));
    }
}
make('Sb_Val324', ConnectApi.CredentialAuthenticationProtocol.Custom, null, new List<String>{ 'Sb_P' }, new Map<String, String>{});
insert new PermissionSet(Name = 'Sb_Val324', Label = 'Sb_Val324');
// next transaction
String say(Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    return e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>') + code;
}
Id principalId(String ext) {
    return (Id) ConnectApi.NamedCredentials.getExternalCredential(ext).principals[0].id;
}
void access(String label, String ext) {
    System.debug('-- ' + label);
    try {
        ConnectApi.ExternalCredential c = ConnectApi.NamedCredentials.getExternalCredential(ext);
        System.debug('status=' + c.authenticationStatus + ' principal=' + c.principals[0].authenticationStatus);
        List<String> lines = new List<String>();
        for (ConnectApi.ExternalCredentialPrincipalAccess a : c.principals[0].principalAccess) lines.add(a.developerName + ' ' + a.type);
        lines.sort();
        System.debug('access=' + lines);
        for (ConnectApi.ExternalCredential listed : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
            if (listed.developerName == ext) System.debug('listed status=' + listed.authenticationStatus + ' access=' + listed.principals[0].principalAccess.size());
        }
    } catch (Exception e) {
        System.debug(say(e));
    }
}
void rows(String label) {
    System.debug('-- ' + label);
    for (SetupEntityAccess a : [SELECT Parent.Name, SetupEntityType, SetupEntityId FROM SetupEntityAccess WHERE Parent.Name LIKE 'Sb_Val%' ORDER BY Parent.Name]) {
        System.debug(a.Parent.Name + ' ' + a.SetupEntityType + ' ' + String.valueOf(a.SetupEntityId).left(3));
    }
}
void add(String label, SObject row) {
    try {
        insert row;
        System.debug(label + ' inserted ' + String.valueOf(row.Id).left(3));
    } catch (Exception e) {
        System.debug(label + ' ' + say(e));
    }
}
PermissionSet ps = [SELECT Id FROM PermissionSet WHERE Name = 'Sb_Val324'];
Id principal = principalId('Sb_Val324');
System.debug('principal prefix ' + String.valueOf(principal).left(3) + ' ' + principal.getSobjectType());
SetupEntityAccess row = new SetupEntityAccess(ParentId = ps.Id, SetupEntityId = principal);
add('first', row);
add('duplicate', new SetupEntityAccess(ParentId = ps.Id, SetupEntityId = principal));
add('unknown principal id', new SetupEntityAccess(ParentId = ps.Id, SetupEntityId = String.valueOf(principal).left(3) + '000000000000'));
add('no principal', new SetupEntityAccess(ParentId = ps.Id));
add('no parent', new SetupEntityAccess(SetupEntityId = principal));
add('profile permission set', new SetupEntityAccess(ParentId = [SELECT Id FROM PermissionSet WHERE IsOwnedByProfile = true AND Profile.Name = 'Standard User'].Id, SetupEntityId = principal));
add('the external credential id', new SetupEntityAccess(ParentId = ps.Id, SetupEntityId = ConnectApi.NamedCredentials.getExternalCredential('Sb_Val324').id));
rows('rows');
access('after insert', 'Sb_Val324');
// next transaction
String say(Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    return e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>') + code;
}
Id principalId(String ext) {
    return (Id) ConnectApi.NamedCredentials.getExternalCredential(ext).principals[0].id;
}
void access(String label, String ext) {
    System.debug('-- ' + label);
    try {
        ConnectApi.ExternalCredential c = ConnectApi.NamedCredentials.getExternalCredential(ext);
        System.debug('status=' + c.authenticationStatus + ' principal=' + c.principals[0].authenticationStatus);
        List<String> lines = new List<String>();
        for (ConnectApi.ExternalCredentialPrincipalAccess a : c.principals[0].principalAccess) lines.add(a.developerName + ' ' + a.type);
        lines.sort();
        System.debug('access=' + lines);
        for (ConnectApi.ExternalCredential listed : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
            if (listed.developerName == ext) System.debug('listed status=' + listed.authenticationStatus + ' access=' + listed.principals[0].principalAccess.size());
        }
    } catch (Exception e) {
        System.debug(say(e));
    }
}
void rows(String label) {
    System.debug('-- ' + label);
    for (SetupEntityAccess a : [SELECT Parent.Name, SetupEntityType, SetupEntityId FROM SetupEntityAccess WHERE Parent.Name LIKE 'Sb_Val%' ORDER BY Parent.Name]) {
        System.debug(a.Parent.Name + ' ' + a.SetupEntityType + ' ' + String.valueOf(a.SetupEntityId).left(3));
    }
}
delete [SELECT Id FROM SetupEntityAccess WHERE SetupEntityId = :principalId('Sb_Val324')];
rows('after delete');
access('after delete', 'Sb_Val324');
// next transaction
String say(Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    return e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>') + code;
}
void clean(String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
    } catch (Exception e) {
        System.debug('clean ' + name + ' ' + say(e));
    }
}
delete [SELECT Id FROM PermissionSet WHERE Name = 'Sb_Val324'];
clean('Sb_Val324');
