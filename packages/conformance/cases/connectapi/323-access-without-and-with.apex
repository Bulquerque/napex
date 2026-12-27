// What an administrator without access to a principal reads, stores and sends, and what changes once a permission set gives access (card 173 Q72).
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
make('Sb_Val323', ConnectApi.CredentialAuthenticationProtocol.Custom, null, new List<String>{ 'Sb_P' }, new Map<String, String>{});
insert new PermissionSet(Name = 'Sb_Val323', Label = 'Sb_Val323');
// next transaction
String say(Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    return e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>') + code;
}
ConnectApi.ExternalCredentialInput linked = new ConnectApi.ExternalCredentialInput();
linked.developerName = 'Sb_Val323';
ConnectApi.NamedCredentialInput n = new ConnectApi.NamedCredentialInput();
n.developerName = 'Sb_Val323Named';
n.masterLabel = 'Sb_Val323Named';
n.type = ConnectApi.NamedCredentialType.SecuredEndpoint;
n.calloutUrl = 'https://example.com';
ConnectApi.NamedCredentialCalloutOptionsInput o = new ConnectApi.NamedCredentialCalloutOptionsInput();
o.generateAuthorizationHeader = false;
o.allowMergeFieldsInHeader = true;
o.allowMergeFieldsInBody = false;
n.calloutOptions = o;
n.externalCredentials = new List<ConnectApi.ExternalCredentialInput>{ linked };
ConnectApi.NamedCredentials.createNamedCredential(n);
System.debug(ConnectApi.NamedCredentials.getNamedCredential('Sb_Val323Named').calloutStatus);
// next transaction
String say(Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    return e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>') + code;
}
String cut(String s) {
    return s == null || s.length() <= 40 ? (s == null ? 'null' : '"' + s + '"') : 'length ' + s.length();
}
String form(String s) {
    return s == null ? 'null' : 'length ' + s.length();
}
void show(ConnectApi.Credential c) {
    System.debug(c.externalCredential + ' ' + c.principalName + ' ' + c.principalType + ' ' + c.authenticationProtocol + ' ' + c.authenticationProtocolVariant);
    System.debug('status=' + c.authenticationStatus + ' revision=' + c.revision + ' fingerprint=' + form(c.fingerprint));
    if (c.credentials == null) {
        System.debug('credentials=null');
        return;
    }
    System.debug('credentials size=' + c.credentials.size());
    List<String> keys = new List<String>(c.credentials.keySet());
    keys.sort();
    for (String key : keys) {
        ConnectApi.CredentialValue v = c.credentials.get(key);
        System.debug(key + ': encrypted=' + v.encrypted + ' value=' + cut(v.value) + ' revision=' + v.revision + ' id=' + form(v.id));
    }
}
ConnectApi.CredentialValueInput val(String value, Boolean encrypted) {
    ConnectApi.CredentialValueInput v = new ConnectApi.CredentialValueInput();
    v.value = value;
    v.encrypted = encrypted;
    return v;
}
ConnectApi.CredentialInput input(String ext, String principal, ConnectApi.CredentialAuthenticationProtocol protocol, Map<String, ConnectApi.CredentialValueInput> values) {
    ConnectApi.CredentialInput i = new ConnectApi.CredentialInput();
    i.externalCredential = ext;
    i.principalName = principal;
    i.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
    i.authenticationProtocol = protocol;
    i.credentials = values;
    return i;
}
void get(String label, String ext, String principal) {
    System.debug('-- ' + label);
    try {
        show(ConnectApi.NamedCredentials.getCredential(ext, principal, ConnectApi.CredentialPrincipalType.NamedPrincipal));
    } catch (Exception e) {
        System.debug(say(e));
    }
}
void create(String label, ConnectApi.CredentialInput i) {
    System.debug('-- ' + label);
    try {
        show(ConnectApi.NamedCredentials.createCredential(i));
    } catch (Exception e) {
        System.debug(say(e));
    }
}
void change(String label, ConnectApi.CredentialInput i) {
    System.debug('-- ' + label);
    try {
        show(ConnectApi.NamedCredentials.updateCredential(i));
    } catch (Exception e) {
        System.debug(say(e));
    }
}
void drop(String label, String ext, String principal, ConnectApi.CredentialPrincipalType type) {
    System.debug('-- ' + label);
    try {
        ConnectApi.NamedCredentials.deleteCredential(ext, principal, type);
        System.debug('deleted');
    } catch (Exception e) {
        System.debug(say(e));
    }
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
void call(String label, String named) {
    HttpRequest r = new HttpRequest();
    r.setEndpoint('callout:' + named);
    r.setMethod('GET');
    r.setHeader('X-Sb', '{!$Credential.' + named.removeEnd('Named') + '.a}');
    try {
        System.debug(label + ' status ' + (new Http().send(r).getStatusCode() > 0 ? 'received' : 'none'));
    } catch (Exception e) {
        System.debug(label + ' ' + say(e));
    }
}
access('no access', 'Sb_Val323');
get('no access, nothing stored', 'Sb_Val323', 'Sb_P');
create('no access, create', input('Sb_Val323', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ 'a' => val('one', false) }));
get('no access, read', 'Sb_Val323', 'Sb_P');
call('no access, callout', 'Sb_Val323Named');
// next transaction
String say(Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    return e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>') + code;
}
String cut(String s) {
    return s == null || s.length() <= 40 ? (s == null ? 'null' : '"' + s + '"') : 'length ' + s.length();
}
String form(String s) {
    return s == null ? 'null' : 'length ' + s.length();
}
void show(ConnectApi.Credential c) {
    System.debug(c.externalCredential + ' ' + c.principalName + ' ' + c.principalType + ' ' + c.authenticationProtocol + ' ' + c.authenticationProtocolVariant);
    System.debug('status=' + c.authenticationStatus + ' revision=' + c.revision + ' fingerprint=' + form(c.fingerprint));
    if (c.credentials == null) {
        System.debug('credentials=null');
        return;
    }
    System.debug('credentials size=' + c.credentials.size());
    List<String> keys = new List<String>(c.credentials.keySet());
    keys.sort();
    for (String key : keys) {
        ConnectApi.CredentialValue v = c.credentials.get(key);
        System.debug(key + ': encrypted=' + v.encrypted + ' value=' + cut(v.value) + ' revision=' + v.revision + ' id=' + form(v.id));
    }
}
ConnectApi.CredentialValueInput val(String value, Boolean encrypted) {
    ConnectApi.CredentialValueInput v = new ConnectApi.CredentialValueInput();
    v.value = value;
    v.encrypted = encrypted;
    return v;
}
ConnectApi.CredentialInput input(String ext, String principal, ConnectApi.CredentialAuthenticationProtocol protocol, Map<String, ConnectApi.CredentialValueInput> values) {
    ConnectApi.CredentialInput i = new ConnectApi.CredentialInput();
    i.externalCredential = ext;
    i.principalName = principal;
    i.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
    i.authenticationProtocol = protocol;
    i.credentials = values;
    return i;
}
void get(String label, String ext, String principal) {
    System.debug('-- ' + label);
    try {
        show(ConnectApi.NamedCredentials.getCredential(ext, principal, ConnectApi.CredentialPrincipalType.NamedPrincipal));
    } catch (Exception e) {
        System.debug(say(e));
    }
}
void create(String label, ConnectApi.CredentialInput i) {
    System.debug('-- ' + label);
    try {
        show(ConnectApi.NamedCredentials.createCredential(i));
    } catch (Exception e) {
        System.debug(say(e));
    }
}
void change(String label, ConnectApi.CredentialInput i) {
    System.debug('-- ' + label);
    try {
        show(ConnectApi.NamedCredentials.updateCredential(i));
    } catch (Exception e) {
        System.debug(say(e));
    }
}
void drop(String label, String ext, String principal, ConnectApi.CredentialPrincipalType type) {
    System.debug('-- ' + label);
    try {
        ConnectApi.NamedCredentials.deleteCredential(ext, principal, type);
        System.debug('deleted');
    } catch (Exception e) {
        System.debug(say(e));
    }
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
void call(String label, String named) {
    HttpRequest r = new HttpRequest();
    r.setEndpoint('callout:' + named);
    r.setMethod('GET');
    r.setHeader('X-Sb', '{!$Credential.' + named.removeEnd('Named') + '.a}');
    try {
        System.debug(label + ' status ' + (new Http().send(r).getStatusCode() > 0 ? 'received' : 'none'));
    } catch (Exception e) {
        System.debug(label + ' ' + say(e));
    }
}
access('no access, next transaction', 'Sb_Val323');
call('no access, callout', 'Sb_Val323Named');
// next transaction
String say(Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    return e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>') + code;
}
String cut(String s) {
    return s == null || s.length() <= 40 ? (s == null ? 'null' : '"' + s + '"') : 'length ' + s.length();
}
String form(String s) {
    return s == null ? 'null' : 'length ' + s.length();
}
void show(ConnectApi.Credential c) {
    System.debug(c.externalCredential + ' ' + c.principalName + ' ' + c.principalType + ' ' + c.authenticationProtocol + ' ' + c.authenticationProtocolVariant);
    System.debug('status=' + c.authenticationStatus + ' revision=' + c.revision + ' fingerprint=' + form(c.fingerprint));
    if (c.credentials == null) {
        System.debug('credentials=null');
        return;
    }
    System.debug('credentials size=' + c.credentials.size());
    List<String> keys = new List<String>(c.credentials.keySet());
    keys.sort();
    for (String key : keys) {
        ConnectApi.CredentialValue v = c.credentials.get(key);
        System.debug(key + ': encrypted=' + v.encrypted + ' value=' + cut(v.value) + ' revision=' + v.revision + ' id=' + form(v.id));
    }
}
ConnectApi.CredentialValueInput val(String value, Boolean encrypted) {
    ConnectApi.CredentialValueInput v = new ConnectApi.CredentialValueInput();
    v.value = value;
    v.encrypted = encrypted;
    return v;
}
ConnectApi.CredentialInput input(String ext, String principal, ConnectApi.CredentialAuthenticationProtocol protocol, Map<String, ConnectApi.CredentialValueInput> values) {
    ConnectApi.CredentialInput i = new ConnectApi.CredentialInput();
    i.externalCredential = ext;
    i.principalName = principal;
    i.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
    i.authenticationProtocol = protocol;
    i.credentials = values;
    return i;
}
void get(String label, String ext, String principal) {
    System.debug('-- ' + label);
    try {
        show(ConnectApi.NamedCredentials.getCredential(ext, principal, ConnectApi.CredentialPrincipalType.NamedPrincipal));
    } catch (Exception e) {
        System.debug(say(e));
    }
}
void create(String label, ConnectApi.CredentialInput i) {
    System.debug('-- ' + label);
    try {
        show(ConnectApi.NamedCredentials.createCredential(i));
    } catch (Exception e) {
        System.debug(say(e));
    }
}
void change(String label, ConnectApi.CredentialInput i) {
    System.debug('-- ' + label);
    try {
        show(ConnectApi.NamedCredentials.updateCredential(i));
    } catch (Exception e) {
        System.debug(say(e));
    }
}
void drop(String label, String ext, String principal, ConnectApi.CredentialPrincipalType type) {
    System.debug('-- ' + label);
    try {
        ConnectApi.NamedCredentials.deleteCredential(ext, principal, type);
        System.debug('deleted');
    } catch (Exception e) {
        System.debug(say(e));
    }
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
PermissionSet ps = [SELECT Id FROM PermissionSet WHERE Name = 'Sb_Val323'];
insert new SetupEntityAccess(ParentId = ps.Id, SetupEntityId = principalId('Sb_Val323'));
access('row, not assigned', 'Sb_Val323');
insert new PermissionSetAssignment(PermissionSetId = ps.Id, AssigneeId = UserInfo.getUserId());
access('assigned, same transaction', 'Sb_Val323');
get('assigned, same transaction', 'Sb_Val323', 'Sb_P');
// next transaction
String say(Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    return e.getTypeName() + ': ' + e.getMessage().replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>') + code;
}
String cut(String s) {
    return s == null || s.length() <= 40 ? (s == null ? 'null' : '"' + s + '"') : 'length ' + s.length();
}
String form(String s) {
    return s == null ? 'null' : 'length ' + s.length();
}
void show(ConnectApi.Credential c) {
    System.debug(c.externalCredential + ' ' + c.principalName + ' ' + c.principalType + ' ' + c.authenticationProtocol + ' ' + c.authenticationProtocolVariant);
    System.debug('status=' + c.authenticationStatus + ' revision=' + c.revision + ' fingerprint=' + form(c.fingerprint));
    if (c.credentials == null) {
        System.debug('credentials=null');
        return;
    }
    System.debug('credentials size=' + c.credentials.size());
    List<String> keys = new List<String>(c.credentials.keySet());
    keys.sort();
    for (String key : keys) {
        ConnectApi.CredentialValue v = c.credentials.get(key);
        System.debug(key + ': encrypted=' + v.encrypted + ' value=' + cut(v.value) + ' revision=' + v.revision + ' id=' + form(v.id));
    }
}
ConnectApi.CredentialValueInput val(String value, Boolean encrypted) {
    ConnectApi.CredentialValueInput v = new ConnectApi.CredentialValueInput();
    v.value = value;
    v.encrypted = encrypted;
    return v;
}
ConnectApi.CredentialInput input(String ext, String principal, ConnectApi.CredentialAuthenticationProtocol protocol, Map<String, ConnectApi.CredentialValueInput> values) {
    ConnectApi.CredentialInput i = new ConnectApi.CredentialInput();
    i.externalCredential = ext;
    i.principalName = principal;
    i.principalType = ConnectApi.CredentialPrincipalType.NamedPrincipal;
    i.authenticationProtocol = protocol;
    i.credentials = values;
    return i;
}
void get(String label, String ext, String principal) {
    System.debug('-- ' + label);
    try {
        show(ConnectApi.NamedCredentials.getCredential(ext, principal, ConnectApi.CredentialPrincipalType.NamedPrincipal));
    } catch (Exception e) {
        System.debug(say(e));
    }
}
void create(String label, ConnectApi.CredentialInput i) {
    System.debug('-- ' + label);
    try {
        show(ConnectApi.NamedCredentials.createCredential(i));
    } catch (Exception e) {
        System.debug(say(e));
    }
}
void change(String label, ConnectApi.CredentialInput i) {
    System.debug('-- ' + label);
    try {
        show(ConnectApi.NamedCredentials.updateCredential(i));
    } catch (Exception e) {
        System.debug(say(e));
    }
}
void drop(String label, String ext, String principal, ConnectApi.CredentialPrincipalType type) {
    System.debug('-- ' + label);
    try {
        ConnectApi.NamedCredentials.deleteCredential(ext, principal, type);
        System.debug('deleted');
    } catch (Exception e) {
        System.debug(say(e));
    }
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
void call(String label, String named) {
    HttpRequest r = new HttpRequest();
    r.setEndpoint('callout:' + named);
    r.setMethod('GET');
    r.setHeader('X-Sb', '{!$Credential.' + named.removeEnd('Named') + '.a}');
    try {
        System.debug(label + ' status ' + (new Http().send(r).getStatusCode() > 0 ? 'received' : 'none'));
    } catch (Exception e) {
        System.debug(label + ' ' + say(e));
    }
}
access('assigned, next transaction', 'Sb_Val323');
get('assigned, next transaction', 'Sb_Val323', 'Sb_P');
call('assigned, callout', 'Sb_Val323Named');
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
delete [SELECT Id FROM PermissionSetAssignment WHERE PermissionSet.Name = 'Sb_Val323'];
delete [SELECT Id FROM PermissionSet WHERE Name = 'Sb_Val323'];
try { ConnectApi.NamedCredentials.deleteNamedCredential('Sb_Val323Named'); } catch (Exception e) { System.debug(say(e)); }
clean('Sb_Val323');
