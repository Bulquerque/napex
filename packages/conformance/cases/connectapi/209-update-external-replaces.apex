// What an update of an external credential does with principals, parameters and headers that the input leaves out, sends as null or sends empty, and which ids and sequence numbers stay.
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
ConnectApi.ExternalCredentialPrincipalInput principal(String name, ConnectApi.CredentialPrincipalType type) {
    ConnectApi.ExternalCredentialPrincipalInput p = new ConnectApi.ExternalCredentialPrincipalInput();
    p.principalName = name;
    p.principalType = type;
    p.sequenceNumber = 1;
    return p;
}
ConnectApi.ExternalCredentialParameterInput param(ConnectApi.ExternalCredentialParameterType type, String name, String value) {
    ConnectApi.ExternalCredentialParameterInput p = new ConnectApi.ExternalCredentialParameterInput();
    p.parameterType = type;
    p.parameterName = name;
    p.parameterValue = value;
    return p;
}
ConnectApi.ExternalCredentialInput external(String name) {
    ConnectApi.ExternalCredentialInput i = new ConnectApi.ExternalCredentialInput();
    i.developerName = name;
    i.masterLabel = name + ' label';
    i.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Custom;
    i.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>{ principal('Sb_P1', ConnectApi.CredentialPrincipalType.NamedPrincipal) };
    return i;
}
void makeExternal(String label, ConnectApi.ExternalCredentialInput i) {
    try {
        System.debug(label + ' = ' + show(ConnectApi.NamedCredentials.createExternalCredential(i)));
    } catch (Exception e) {
        fail(label, e);
    }
}
ConnectApi.NamedCredentialInput named(String name, String externalName) {
    ConnectApi.NamedCredentialInput i = new ConnectApi.NamedCredentialInput();
    i.developerName = name;
    i.masterLabel = name + ' label';
    i.type = ConnectApi.NamedCredentialType.SecuredEndpoint;
    i.calloutUrl = 'https://api.example.com';
    ConnectApi.NamedCredentialCalloutOptionsInput o = new ConnectApi.NamedCredentialCalloutOptionsInput();
    o.allowMergeFieldsInBody = false;
    o.allowMergeFieldsInHeader = false;
    o.generateAuthorizationHeader = true;
    i.calloutOptions = o;
    if (externalName != null) {
        ConnectApi.ExternalCredentialInput x = new ConnectApi.ExternalCredentialInput();
        x.developerName = externalName;
        i.externalCredentials = new List<ConnectApi.ExternalCredentialInput>{ x };
    }
    return i;
}
void makeNamed(String label, ConnectApi.NamedCredentialInput i) {
    try {
        System.debug(label + ' = ' + show(ConnectApi.NamedCredentials.createNamedCredential(i)));
    } catch (Exception e) {
        fail(label, e);
    }
}
void readExternal(String name) {
    try {
        System.debug(name + ' read = ' + show(ConnectApi.NamedCredentials.getExternalCredential(name)));
    } catch (Exception e) {
        fail(name + ' read', e);
    }
}
void readNamed(String name) {
    try {
        System.debug(name + ' read = ' + show(ConnectApi.NamedCredentials.getNamedCredential(name)));
    } catch (Exception e) {
        fail(name + ' read', e);
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
ConnectApi.CredentialCustomHeaderInput header(String name, String value, Integer sequence) {
    ConnectApi.CredentialCustomHeaderInput h = new ConnectApi.CredentialCustomHeaderInput();
    h.headerName = name;
    h.headerValue = value;
    h.sequenceNumber = sequence;
    return h;
}
void updateExternal(String label, String name, ConnectApi.ExternalCredentialInput i) {
    try {
        System.debug(label + ' = ' + show(ConnectApi.NamedCredentials.updateExternalCredential(name, i)));
    } catch (Exception e) {
        fail(label, e);
    }
}
void updateNamed(String label, String name, ConnectApi.NamedCredentialInput i) {
    try {
        System.debug(label + ' = ' + show(ConnectApi.NamedCredentials.updateNamedCredential(name, i)));
    } catch (Exception e) {
        fail(label, e);
    }
}
ConnectApi.ExternalCredentialInput full(String name) {
    ConnectApi.ExternalCredentialInput i = external(name);
    ConnectApi.ExternalCredentialPrincipalInput second = principal('Sb_P2', ConnectApi.CredentialPrincipalType.NamedPrincipal);
    second.sequenceNumber = 2;
    i.principals.add(second);
    i.customHeaders = new List<ConnectApi.CredentialCustomHeaderInput>{ header('X-One', 'one', 1), header('X-Two', 'two', 2) };
    return i;
}
ConnectApi.ExternalCredentialInput bare(String name) {
    ConnectApi.ExternalCredentialInput i = external(name);
    i.principals = null;
    return i;
}
void ids(String label, ConnectApi.ExternalCredential a, String name) {
    ConnectApi.ExternalCredential b = ConnectApi.NamedCredentials.getExternalCredential(name);
    System.debug(label + ' credential id same=' + (a.id == b.id));
    for (ConnectApi.ExternalCredentialPrincipal p : a.principals) {
        for (ConnectApi.ExternalCredentialPrincipal q : b.principals) {
            if (p.principalName == q.principalName) System.debug(label + ' ' + p.principalName + ' id same=' + (p.id == q.id));
        }
    }
    for (ConnectApi.CredentialCustomHeader p : a.customHeaders) {
        for (ConnectApi.CredentialCustomHeader q : b.customHeaders) {
            if (p.headerName == q.headerName) System.debug(label + ' ' + p.headerName + ' id same=' + (p.id == q.id));
        }
    }
}
makeExternal('a', full('Sb_Run209a'));
ConnectApi.ExternalCredential a = ConnectApi.NamedCredentials.getExternalCredential('Sb_Run209a');
updateExternal('same input again', 'Sb_Run209a', full('Sb_Run209a'));
ids('same input', a, 'Sb_Run209a');
updateExternal('lists left out', 'Sb_Run209a', bare('Sb_Run209a'));
makeExternal('b', full('Sb_Run209b'));
ConnectApi.ExternalCredentialInput i = bare('Sb_Run209b');
i.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>();
i.customHeaders = new List<ConnectApi.CredentialCustomHeaderInput>();
i.parameters = new List<ConnectApi.ExternalCredentialParameterInput>();
updateExternal('empty lists', 'Sb_Run209b', i);
// next transaction
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
ConnectApi.ExternalCredentialPrincipalInput principal(String name, ConnectApi.CredentialPrincipalType type) {
    ConnectApi.ExternalCredentialPrincipalInput p = new ConnectApi.ExternalCredentialPrincipalInput();
    p.principalName = name;
    p.principalType = type;
    p.sequenceNumber = 1;
    return p;
}
ConnectApi.ExternalCredentialParameterInput param(ConnectApi.ExternalCredentialParameterType type, String name, String value) {
    ConnectApi.ExternalCredentialParameterInput p = new ConnectApi.ExternalCredentialParameterInput();
    p.parameterType = type;
    p.parameterName = name;
    p.parameterValue = value;
    return p;
}
ConnectApi.ExternalCredentialInput external(String name) {
    ConnectApi.ExternalCredentialInput i = new ConnectApi.ExternalCredentialInput();
    i.developerName = name;
    i.masterLabel = name + ' label';
    i.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Custom;
    i.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>{ principal('Sb_P1', ConnectApi.CredentialPrincipalType.NamedPrincipal) };
    return i;
}
void makeExternal(String label, ConnectApi.ExternalCredentialInput i) {
    try {
        System.debug(label + ' = ' + show(ConnectApi.NamedCredentials.createExternalCredential(i)));
    } catch (Exception e) {
        fail(label, e);
    }
}
ConnectApi.NamedCredentialInput named(String name, String externalName) {
    ConnectApi.NamedCredentialInput i = new ConnectApi.NamedCredentialInput();
    i.developerName = name;
    i.masterLabel = name + ' label';
    i.type = ConnectApi.NamedCredentialType.SecuredEndpoint;
    i.calloutUrl = 'https://api.example.com';
    ConnectApi.NamedCredentialCalloutOptionsInput o = new ConnectApi.NamedCredentialCalloutOptionsInput();
    o.allowMergeFieldsInBody = false;
    o.allowMergeFieldsInHeader = false;
    o.generateAuthorizationHeader = true;
    i.calloutOptions = o;
    if (externalName != null) {
        ConnectApi.ExternalCredentialInput x = new ConnectApi.ExternalCredentialInput();
        x.developerName = externalName;
        i.externalCredentials = new List<ConnectApi.ExternalCredentialInput>{ x };
    }
    return i;
}
void makeNamed(String label, ConnectApi.NamedCredentialInput i) {
    try {
        System.debug(label + ' = ' + show(ConnectApi.NamedCredentials.createNamedCredential(i)));
    } catch (Exception e) {
        fail(label, e);
    }
}
void readExternal(String name) {
    try {
        System.debug(name + ' read = ' + show(ConnectApi.NamedCredentials.getExternalCredential(name)));
    } catch (Exception e) {
        fail(name + ' read', e);
    }
}
void readNamed(String name) {
    try {
        System.debug(name + ' read = ' + show(ConnectApi.NamedCredentials.getNamedCredential(name)));
    } catch (Exception e) {
        fail(name + ' read', e);
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
ConnectApi.CredentialCustomHeaderInput header(String name, String value, Integer sequence) {
    ConnectApi.CredentialCustomHeaderInput h = new ConnectApi.CredentialCustomHeaderInput();
    h.headerName = name;
    h.headerValue = value;
    h.sequenceNumber = sequence;
    return h;
}
void updateExternal(String label, String name, ConnectApi.ExternalCredentialInput i) {
    try {
        System.debug(label + ' = ' + show(ConnectApi.NamedCredentials.updateExternalCredential(name, i)));
    } catch (Exception e) {
        fail(label, e);
    }
}
void updateNamed(String label, String name, ConnectApi.NamedCredentialInput i) {
    try {
        System.debug(label + ' = ' + show(ConnectApi.NamedCredentials.updateNamedCredential(name, i)));
    } catch (Exception e) {
        fail(label, e);
    }
}
readExternal('Sb_Run209a');
readExternal('Sb_Run209b');
makeExternal('c', external('Sb_Run209c'));
ConnectApi.ExternalCredential c = ConnectApi.NamedCredentials.getExternalCredential('Sb_Run209c');
ConnectApi.ExternalCredentialInput i = external('Sb_Run209c');
i.principals[0].id = c.principals[0].id;
i.principals[0].principalName = 'Sb_Renamed';
updateExternal('principal renamed with its id', 'Sb_Run209c', i);
System.debug('renamed keeps id=' + (ConnectApi.NamedCredentials.getExternalCredential('Sb_Run209c').principals[0].id == c.principals[0].id));
i = external('Sb_Run209c');
i.principals[0].principalName = 'Sb_Other';
updateExternal('principal of another name without id', 'Sb_Run209c', i);
i.principals[0].principalName = 'Sb_P1';
i.principals[0].id = c.principals[0].id;
updateExternal('the id of a removed principal', 'Sb_Run209c', i);
i.principals[0].id = 'nonsense';
updateExternal('a malformed principal id', 'Sb_Run209c', i);
ConnectApi.ExternalCredentialInput h = external('Sb_Run209c');
h.customHeaders = new List<ConnectApi.CredentialCustomHeaderInput>{ header('X-One', 'one', 1) };
updateExternal('one header', 'Sb_Run209c', h);
ConnectApi.ExternalCredential before = ConnectApi.NamedCredentials.getExternalCredential('Sb_Run209c');
h.customHeaders[0].headerValue = 'changed';
updateExternal('header changed without id', 'Sb_Run209c', h);
System.debug('header without id keeps id=' + (before.customHeaders[0].id == ConnectApi.NamedCredentials.getExternalCredential('Sb_Run209c').customHeaders[0].id));
h.customHeaders[0].headerName = 'X-New';
h.customHeaders[0].id = before.customHeaders[0].id;
updateExternal('header renamed with id', 'Sb_Run209c', h);
System.debug('header with id keeps id=' + (before.customHeaders[0].id == ConnectApi.NamedCredentials.getExternalCredential('Sb_Run209c').customHeaders[0].id));
// next transaction
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
ConnectApi.ExternalCredentialPrincipalInput principal(String name, ConnectApi.CredentialPrincipalType type) {
    ConnectApi.ExternalCredentialPrincipalInput p = new ConnectApi.ExternalCredentialPrincipalInput();
    p.principalName = name;
    p.principalType = type;
    p.sequenceNumber = 1;
    return p;
}
ConnectApi.ExternalCredentialParameterInput param(ConnectApi.ExternalCredentialParameterType type, String name, String value) {
    ConnectApi.ExternalCredentialParameterInput p = new ConnectApi.ExternalCredentialParameterInput();
    p.parameterType = type;
    p.parameterName = name;
    p.parameterValue = value;
    return p;
}
ConnectApi.ExternalCredentialInput external(String name) {
    ConnectApi.ExternalCredentialInput i = new ConnectApi.ExternalCredentialInput();
    i.developerName = name;
    i.masterLabel = name + ' label';
    i.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Custom;
    i.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>{ principal('Sb_P1', ConnectApi.CredentialPrincipalType.NamedPrincipal) };
    return i;
}
void makeExternal(String label, ConnectApi.ExternalCredentialInput i) {
    try {
        System.debug(label + ' = ' + show(ConnectApi.NamedCredentials.createExternalCredential(i)));
    } catch (Exception e) {
        fail(label, e);
    }
}
ConnectApi.NamedCredentialInput named(String name, String externalName) {
    ConnectApi.NamedCredentialInput i = new ConnectApi.NamedCredentialInput();
    i.developerName = name;
    i.masterLabel = name + ' label';
    i.type = ConnectApi.NamedCredentialType.SecuredEndpoint;
    i.calloutUrl = 'https://api.example.com';
    ConnectApi.NamedCredentialCalloutOptionsInput o = new ConnectApi.NamedCredentialCalloutOptionsInput();
    o.allowMergeFieldsInBody = false;
    o.allowMergeFieldsInHeader = false;
    o.generateAuthorizationHeader = true;
    i.calloutOptions = o;
    if (externalName != null) {
        ConnectApi.ExternalCredentialInput x = new ConnectApi.ExternalCredentialInput();
        x.developerName = externalName;
        i.externalCredentials = new List<ConnectApi.ExternalCredentialInput>{ x };
    }
    return i;
}
void makeNamed(String label, ConnectApi.NamedCredentialInput i) {
    try {
        System.debug(label + ' = ' + show(ConnectApi.NamedCredentials.createNamedCredential(i)));
    } catch (Exception e) {
        fail(label, e);
    }
}
void readExternal(String name) {
    try {
        System.debug(name + ' read = ' + show(ConnectApi.NamedCredentials.getExternalCredential(name)));
    } catch (Exception e) {
        fail(name + ' read', e);
    }
}
void readNamed(String name) {
    try {
        System.debug(name + ' read = ' + show(ConnectApi.NamedCredentials.getNamedCredential(name)));
    } catch (Exception e) {
        fail(name + ' read', e);
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
ConnectApi.CredentialCustomHeaderInput header(String name, String value, Integer sequence) {
    ConnectApi.CredentialCustomHeaderInput h = new ConnectApi.CredentialCustomHeaderInput();
    h.headerName = name;
    h.headerValue = value;
    h.sequenceNumber = sequence;
    return h;
}
void updateExternal(String label, String name, ConnectApi.ExternalCredentialInput i) {
    try {
        System.debug(label + ' = ' + show(ConnectApi.NamedCredentials.updateExternalCredential(name, i)));
    } catch (Exception e) {
        fail(label, e);
    }
}
void updateNamed(String label, String name, ConnectApi.NamedCredentialInput i) {
    try {
        System.debug(label + ' = ' + show(ConnectApi.NamedCredentials.updateNamedCredential(name, i)));
    } catch (Exception e) {
        fail(label, e);
    }
}
ConnectApi.ExternalCredentialInput i = external('Sb_Run209d');
i.principals[0].sequenceNumber = 5;
ConnectApi.ExternalCredentialPrincipalInput two = principal('Sb_P2', ConnectApi.CredentialPrincipalType.NamedPrincipal);
two.sequenceNumber = 5;
i.principals.add(two);
i.customHeaders = new List<ConnectApi.CredentialCustomHeaderInput>{ header('X-B', 'b', 7), header('X-A', 'a', 7) };
makeExternal('two principals and two headers of one sequence number', i);
i.developerName = 'Sb_Run209e';
i.masterLabel = 'Sb_Run209e';
i.principals[0].sequenceNumber = null;
i.principals[1].sequenceNumber = null;
i.customHeaders = new List<ConnectApi.CredentialCustomHeaderInput>{ header('X-B', 'b', null), header('X-A', 'a', null) };
makeExternal('principals and headers without sequence number', i);
i.principals[0].sequenceNumber = 1;
i.principals[1].sequenceNumber = 2;
makeExternal('headers without sequence number', i);
// next transaction
String show(Object o) {
    return JSON.serialize(o).replaceAll('"id":"(\\w{3})\\w{15}"', '"id":"$1+15"').replaceAll('https://[^/"]+\\.(salesforce|force)\\.com', 'https://host');
}
void fail(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ((ConnectApi.ConnectApiException) e).getErrorCode() : '-';
    System.debug(label + ' ! ' + e.getTypeName() + ' [' + code + '] ' + e.getMessage().replaceAll('error [0-9]+-[0-9]+ \\(-?[0-9]+\\)', 'error N-N (N)').replaceAll('\\b0[0-9A-Za-z]{2}[A-Za-z0-9]{2}0{3}[0-9A-Za-z]{7}([0-9A-Za-z]{3})?\\b', 'ID'));
}
ConnectApi.ExternalCredentialPrincipalInput principal(String name, ConnectApi.CredentialPrincipalType type) {
    ConnectApi.ExternalCredentialPrincipalInput p = new ConnectApi.ExternalCredentialPrincipalInput();
    p.principalName = name;
    p.principalType = type;
    p.sequenceNumber = 1;
    return p;
}
ConnectApi.ExternalCredentialParameterInput param(ConnectApi.ExternalCredentialParameterType type, String name, String value) {
    ConnectApi.ExternalCredentialParameterInput p = new ConnectApi.ExternalCredentialParameterInput();
    p.parameterType = type;
    p.parameterName = name;
    p.parameterValue = value;
    return p;
}
ConnectApi.ExternalCredentialInput external(String name) {
    ConnectApi.ExternalCredentialInput i = new ConnectApi.ExternalCredentialInput();
    i.developerName = name;
    i.masterLabel = name + ' label';
    i.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Custom;
    i.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>{ principal('Sb_P1', ConnectApi.CredentialPrincipalType.NamedPrincipal) };
    return i;
}
void makeExternal(String label, ConnectApi.ExternalCredentialInput i) {
    try {
        System.debug(label + ' = ' + show(ConnectApi.NamedCredentials.createExternalCredential(i)));
    } catch (Exception e) {
        fail(label, e);
    }
}
ConnectApi.NamedCredentialInput named(String name, String externalName) {
    ConnectApi.NamedCredentialInput i = new ConnectApi.NamedCredentialInput();
    i.developerName = name;
    i.masterLabel = name + ' label';
    i.type = ConnectApi.NamedCredentialType.SecuredEndpoint;
    i.calloutUrl = 'https://api.example.com';
    ConnectApi.NamedCredentialCalloutOptionsInput o = new ConnectApi.NamedCredentialCalloutOptionsInput();
    o.allowMergeFieldsInBody = false;
    o.allowMergeFieldsInHeader = false;
    o.generateAuthorizationHeader = true;
    i.calloutOptions = o;
    if (externalName != null) {
        ConnectApi.ExternalCredentialInput x = new ConnectApi.ExternalCredentialInput();
        x.developerName = externalName;
        i.externalCredentials = new List<ConnectApi.ExternalCredentialInput>{ x };
    }
    return i;
}
void makeNamed(String label, ConnectApi.NamedCredentialInput i) {
    try {
        System.debug(label + ' = ' + show(ConnectApi.NamedCredentials.createNamedCredential(i)));
    } catch (Exception e) {
        fail(label, e);
    }
}
void readExternal(String name) {
    try {
        System.debug(name + ' read = ' + show(ConnectApi.NamedCredentials.getExternalCredential(name)));
    } catch (Exception e) {
        fail(name + ' read', e);
    }
}
void readNamed(String name) {
    try {
        System.debug(name + ' read = ' + show(ConnectApi.NamedCredentials.getNamedCredential(name)));
    } catch (Exception e) {
        fail(name + ' read', e);
    }
}
void dropExternal(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
void dropNamed(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteNamedCredential(name);
        System.debug(label + ' deleted');
    } catch (Exception e) {
        fail(label, e);
    }
}
ConnectApi.CredentialCustomHeaderInput header(String name, String value, Integer sequence) {
    ConnectApi.CredentialCustomHeaderInput h = new ConnectApi.CredentialCustomHeaderInput();
    h.headerName = name;
    h.headerValue = value;
    h.sequenceNumber = sequence;
    return h;
}
void updateExternal(String label, String name, ConnectApi.ExternalCredentialInput i) {
    try {
        System.debug(label + ' = ' + show(ConnectApi.NamedCredentials.updateExternalCredential(name, i)));
    } catch (Exception e) {
        fail(label, e);
    }
}
void updateNamed(String label, String name, ConnectApi.NamedCredentialInput i) {
    try {
        System.debug(label + ' = ' + show(ConnectApi.NamedCredentials.updateNamedCredential(name, i)));
    } catch (Exception e) {
        fail(label, e);
    }
}
dropExternal('clean Sb_Run209a', 'Sb_Run209a');
dropExternal('clean Sb_Run209b', 'Sb_Run209b');
dropExternal('clean Sb_Run209c', 'Sb_Run209c');
dropExternal('clean Sb_Run209d', 'Sb_Run209d');
dropExternal('clean Sb_Run209e', 'Sb_Run209e');
