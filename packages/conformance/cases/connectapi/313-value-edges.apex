// encrypted null, and a null, empty and very long value and unusual keys of a Custom principal (card 173 Q61, Q62, Q64).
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
make('Sb_Val313', ConnectApi.CredentialAuthenticationProtocol.Custom, null, new List<String>{ 'Sb_P' }, new Map<String, String>{});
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
create('encrypted null', input('Sb_Val313', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ 'token' => val('sb-dummy', null) }));
drop('undo', 'Sb_Val313', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
create('value null encrypted', input('Sb_Val313', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ 'token' => val(null, true) }));
drop('undo', 'Sb_Val313', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
create('value null plain', input('Sb_Val313', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ 'token' => val(null, false) }));
drop('undo', 'Sb_Val313', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
create('value empty encrypted', input('Sb_Val313', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ 'token' => val('', true) }));
drop('undo', 'Sb_Val313', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
create('value empty plain', input('Sb_Val313', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ 'token' => val('', false) }));
drop('undo', 'Sb_Val313', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
create('value blank plain', input('Sb_Val313', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ 'token' => val('   ', false) }));
drop('undo', 'Sb_Val313', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
create('value with spaces around', input('Sb_Val313', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ 'token' => val(' sb ', false) }));
drop('undo', 'Sb_Val313', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
create('value 4000', input('Sb_Val313', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ 'token' => val('s'.repeat(4000), false) }));
drop('undo', 'Sb_Val313', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
create('value 4001', input('Sb_Val313', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ 'token' => val('s'.repeat(4001), false) }));
drop('undo', 'Sb_Val313', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
create('value 20000', input('Sb_Val313', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ 'token' => val('s'.repeat(20000), true) }));
drop('undo', 'Sb_Val313', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
create('key with spaces and dot', input('Sb_Val313', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ 'sb key.x' => val('sb', false) }));
drop('undo', 'Sb_Val313', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
create('key 100', input('Sb_Val313', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ 'k'.repeat(100) => val('sb', false) }));
drop('undo', 'Sb_Val313', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
create('key blank', input('Sb_Val313', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ ' ' => val('sb', false) }));
drop('undo', 'Sb_Val313', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
create('two keys that differ in case', input('Sb_Val313', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ 'token' => val('a', false), 'Token' => val('b', false) }));
drop('undo', 'Sb_Val313', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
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
clean('Sb_Val313');
