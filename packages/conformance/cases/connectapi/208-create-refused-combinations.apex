// Which protocols, variants, principal types and parameter types createExternalCredential refuses.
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
Integer n = 0;
List<String> made = new List<String>();
for (ConnectApi.CredentialAuthenticationProtocol protocol : ConnectApi.CredentialAuthenticationProtocol.values()) {
    for (ConnectApi.CredentialPrincipalType type : ConnectApi.CredentialPrincipalType.values()) {
        n++;
        ConnectApi.ExternalCredentialInput i = external('Sb_Run208t' + n);
        i.authenticationProtocol = protocol;
        i.principals[0].principalType = type;
        try {
            ConnectApi.NamedCredentials.createExternalCredential(i);
            System.debug(protocol.name() + ' ' + type.name() + ' ok');
            ConnectApi.NamedCredentials.deleteExternalCredential(i.developerName);
        } catch (Exception e) {
            fail(protocol.name() + ' ' + type.name(), e);
        }
    }
}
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
Integer n = 0;
for (ConnectApi.CredentialAuthenticationProtocol protocol : ConnectApi.CredentialAuthenticationProtocol.values()) {
    for (ConnectApi.CredentialAuthenticationProtocolVariant variant : ConnectApi.CredentialAuthenticationProtocolVariant.values()) {
        n++;
        ConnectApi.ExternalCredentialInput i = external('Sb_Run208v' + n);
        i.authenticationProtocol = protocol;
        i.authenticationProtocolVariant = variant;
        try {
            ConnectApi.NamedCredentials.createExternalCredential(i);
            System.debug(protocol.name() + ' ' + variant.name() + ' ok');
            ConnectApi.NamedCredentials.deleteExternalCredential(i.developerName);
        } catch (Exception e) {
            fail(protocol.name() + ' ' + variant.name(), e);
        }
    }
}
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
Integer n = 0;
for (ConnectApi.ExternalCredentialParameterType type : ConnectApi.ExternalCredentialParameterType.values()) {
    n++;
    ConnectApi.ExternalCredentialInput i = external('Sb_Run208p' + n);
    i.parameters = new List<ConnectApi.ExternalCredentialParameterInput>{ param(type, 'Sb_X', 'https://auth.example.com/x') };
    try {
        ConnectApi.NamedCredentials.createExternalCredential(i);
        System.debug('Custom ' + type.name() + ' ok');
        ConnectApi.NamedCredentials.deleteExternalCredential(i.developerName);
    } catch (Exception e) {
        fail('Custom ' + type.name(), e);
    }
}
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
ConnectApi.ExternalCredentialInput i = external('Sb_Run208a');
i.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.OAuth;
makeExternal('OAuth without variant', i);
i = external('Sb_Run208b');
i.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.OAuth;
i.authenticationProtocolVariant = ConnectApi.CredentialAuthenticationProtocolVariant.ClientCredentialsClientSecret;
makeExternal('OAuth client credentials without URL', i);
i.developerName = 'Sb_Run208c';
i.masterLabel = 'Sb_Run208c';
i.parameters = new List<ConnectApi.ExternalCredentialParameterInput>{ param(ConnectApi.ExternalCredentialParameterType.AuthProviderUrl, 'AuthProviderUrl', 'not a url') };
makeExternal('OAuth with a bad URL', i);
i = external('Sb_Run208d');
i.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.AwsSv4;
makeExternal('AwsSv4 without parameters', i);
ConnectApi.NamedCredentialInput nc = named('Sb_Run208n', null);
nc.type = ConnectApi.NamedCredentialType.PrivateEndpoint;
makeNamed('private endpoint', nc);
nc = named('Sb_Run208k', null);
nc.type = ConnectApi.NamedCredentialType.ExternalKnowledge;
makeNamed('external knowledge', nc);
makeExternal('ec', external('Sb_Run208e'));
nc = named('Sb_Run208n', 'Sb_Run208e');
nc.type = ConnectApi.NamedCredentialType.PrivateEndpoint;
makeNamed('private endpoint with an external credential', nc);
nc = named('Sb_Run208k', 'Sb_Run208e');
nc.type = ConnectApi.NamedCredentialType.ExternalKnowledge;
makeNamed('external knowledge with an external credential', nc);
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
dropNamed('clean Sb_Run208n', 'Sb_Run208n');
dropNamed('clean Sb_Run208k', 'Sb_Run208k');
dropExternal('clean Sb_Run208a', 'Sb_Run208a');
dropExternal('clean Sb_Run208b', 'Sb_Run208b');
dropExternal('clean Sb_Run208c', 'Sb_Run208c');
dropExternal('clean Sb_Run208d', 'Sb_Run208d');
dropExternal('clean Sb_Run208e', 'Sb_Run208e');
