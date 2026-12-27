// What deleteCredential leaves of the status, the map and the principal, and with nothing stored (card 173 Q67, Q68).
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
make('Sb_Val317', ConnectApi.CredentialAuthenticationProtocol.Custom, null, new List<String>{ 'Sb_P' }, new Map<String, String>{});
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
void status(String label, String name) {
    System.debug('-- ' + label);
    try {
        ConnectApi.ExternalCredential c = ConnectApi.NamedCredentials.getExternalCredential(name);
        System.debug('external=' + c.authenticationStatus);
        List<String> lines = new List<String>();
        for (ConnectApi.ExternalCredentialPrincipal p : c.principals) lines.add(p.principalName + ' ' + p.principalType + ' ' + p.authenticationStatus + ' access=' + p.principalAccess.size());
        lines.sort();
        for (String line : lines) System.debug(line);
        for (ConnectApi.ExternalCredential listed : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
            if (listed.developerName == name) System.debug('listed=' + listed.authenticationStatus);
        }
    } catch (Exception e) {
        System.debug(say(e));
    }
}
drop('delete with nothing stored', 'Sb_Val317', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
drop('delete again', 'Sb_Val317', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
get('after', 'Sb_Val317', 'Sb_P');
create('create after that', input('Sb_Val317', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ 'a' => val('sb', true) }));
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
void status(String label, String name) {
    System.debug('-- ' + label);
    try {
        ConnectApi.ExternalCredential c = ConnectApi.NamedCredentials.getExternalCredential(name);
        System.debug('external=' + c.authenticationStatus);
        List<String> lines = new List<String>();
        for (ConnectApi.ExternalCredentialPrincipal p : c.principals) lines.add(p.principalName + ' ' + p.principalType + ' ' + p.authenticationStatus + ' access=' + p.principalAccess.size());
        lines.sort();
        for (String line : lines) System.debug(line);
        for (ConnectApi.ExternalCredential listed : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
            if (listed.developerName == name) System.debug('listed=' + listed.authenticationStatus);
        }
    } catch (Exception e) {
        System.debug(say(e));
    }
}
drop('delete', 'Sb_Val317', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
get('after', 'Sb_Val317', 'Sb_P');
status('after', 'Sb_Val317');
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
void status(String label, String name) {
    System.debug('-- ' + label);
    try {
        ConnectApi.ExternalCredential c = ConnectApi.NamedCredentials.getExternalCredential(name);
        System.debug('external=' + c.authenticationStatus);
        List<String> lines = new List<String>();
        for (ConnectApi.ExternalCredentialPrincipal p : c.principals) lines.add(p.principalName + ' ' + p.principalType + ' ' + p.authenticationStatus + ' access=' + p.principalAccess.size());
        lines.sort();
        for (String line : lines) System.debug(line);
        for (ConnectApi.ExternalCredential listed : ConnectApi.NamedCredentials.getExternalCredentials().externalCredentials) {
            if (listed.developerName == name) System.debug('listed=' + listed.authenticationStatus);
        }
    } catch (Exception e) {
        System.debug(say(e));
    }
}
get('next transaction', 'Sb_Val317', 'Sb_P');
drop('delete again', 'Sb_Val317', 'Sb_P', ConnectApi.CredentialPrincipalType.NamedPrincipal);
change('update after delete', input('Sb_Val317', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ 'a' => val('sb2', true) }));
create('create after delete', input('Sb_Val317', 'Sb_P', ConnectApi.CredentialAuthenticationProtocol.Custom, new Map<String, ConnectApi.CredentialValueInput>{ 'b' => val('sb3', false) }));
status('end', 'Sb_Val317');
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
clean('Sb_Val317');
