// Whether a delete survives a rollback or an uncaught exception, and which repeated sequence numbers are refused.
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
makeExternal('r', external('Sb_Run220r'));
makeExternal('u', external('Sb_Run220u'));
makeExternal('n', external('Sb_Run220n'));
makeNamed('nc', named('Sb_Run220n', 'Sb_Run220n'));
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
Savepoint sp = Database.setSavepoint();
dropExternal('delete r', 'Sb_Run220r');
try {
    Database.rollback(sp);
    System.debug('rolled back');
} catch (Exception e) {
    fail('rollback', e);
}
readExternal('Sb_Run220r');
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
readExternal('Sb_Run220r');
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
dropExternal('delete u', 'Sb_Run220u');
throw new IllegalArgumentException('uncaught');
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
readExternal('Sb_Run220u');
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
Savepoint sp = Database.setSavepoint();
dropNamed('delete named', 'Sb_Run220n');
try {
    Database.rollback(sp);
    System.debug('rolled back');
} catch (Exception e) {
    fail('rollback', e);
}
readNamed('Sb_Run220n');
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
readNamed('Sb_Run220n');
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
Savepoint sp = Database.setSavepoint();
makeExternal('first', external('Sb_Run220a'));
Database.rollback(sp);
sp = Database.setSavepoint();
makeExternal('second', external('Sb_Run220b'));
Database.rollback(sp);
readExternal('Sb_Run220a');
readExternal('Sb_Run220b');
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
ConnectApi.ExternalCredentialInput i = external('Sb_Run220p');
i.principals.add(principal('Sb_P2', ConnectApi.CredentialPrincipalType.NamedPrincipal));
makeExternal('two principals of one sequence number', i);
i = external('Sb_Run220h');
i.customHeaders = new List<ConnectApi.CredentialCustomHeaderInput>();
for (String headerName : new List<String>{ 'X-B', 'X-A' }) {
    ConnectApi.CredentialCustomHeaderInput h = new ConnectApi.CredentialCustomHeaderInput();
    h.headerName = headerName;
    h.headerValue = 'v';
    h.sequenceNumber = 7;
    i.customHeaders.add(h);
}
makeExternal('two headers of one sequence number', i);
i.customHeaders[1].sequenceNumber = 1;
makeExternal('a header and a principal of sequence number 1', i);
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
makeExternal('y', external('Sb_Run220y'));
makeExternal('kept', external('Sb_Run220k'));
makeExternal('used', external('Sb_Run220s'));
makeNamed('using', named('Sb_Run220t', 'Sb_Run220s'));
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
Savepoint sp = Database.setSavepoint();
dropExternal('only delete an unknown one', 'Sb_Run220nope');
try {
    Database.rollback(sp);
    System.debug('rolled back after delete an unknown one');
} catch (Exception e) {
    fail('rollback after delete an unknown one', e);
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
Savepoint sp = Database.setSavepoint();
dropExternal('only delete one in use', 'Sb_Run220s');
try {
    Database.rollback(sp);
    System.debug('rolled back after delete one in use');
} catch (Exception e) {
    fail('rollback after delete one in use', e);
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
Savepoint sp = Database.setSavepoint();
makeExternal('created before the refused deletes', external('Sb_Run220m'));
dropExternal('delete an unknown one', 'Sb_Run220nope');
dropExternal('delete one in use', 'Sb_Run220s');
try {
    Database.rollback(sp);
    System.debug('rolled back');
} catch (Exception e) {
    fail('rollback', e);
}
readExternal('Sb_Run220m');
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
insert new Account(Name = 'Sb_Run220 unknown');
dropExternal('delete an unknown one after an account', 'Sb_Run220nope');
throw new IllegalArgumentException('uncaught');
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
System.debug('accounts=' + [SELECT COUNT() FROM Account WHERE Name = 'Sb_Run220 unknown']);
delete [SELECT Id FROM Account WHERE Name = 'Sb_Run220 unknown'];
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
insert new Account(Name = 'Sb_Run220');
dropExternal('delete after an account', 'Sb_Run220k');
throw new IllegalArgumentException('uncaught');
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
readExternal('Sb_Run220k');
System.debug('accounts=' + [SELECT COUNT() FROM Account WHERE Name = 'Sb_Run220']);
delete [SELECT Id FROM Account WHERE Name = 'Sb_Run220'];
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
makeExternal('created before the delete', external('Sb_Run220x'));
dropExternal('delete y', 'Sb_Run220y');
throw new IllegalArgumentException('uncaught');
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
readExternal('Sb_Run220x');
readExternal('Sb_Run220y');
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
makeExternal('z', external('Sb_Run220z'));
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
insert new PermissionSet(Name = 'Sb_Run220', Label = 'Sb_Run220');
dropExternal('delete z', 'Sb_Run220z');
throw new IllegalArgumentException('uncaught');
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
System.debug('permission sets=' + [SELECT COUNT() FROM PermissionSet WHERE Name = 'Sb_Run220']);
delete [SELECT Id FROM PermissionSet WHERE Name = 'Sb_Run220'];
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
dropNamed('clean Sb_Run220t', 'Sb_Run220t');
dropNamed('clean Sb_Run220n', 'Sb_Run220n');
dropExternal('clean Sb_Run220s', 'Sb_Run220s');
dropExternal('clean Sb_Run220k', 'Sb_Run220k');
dropExternal('clean Sb_Run220m', 'Sb_Run220m');
dropExternal('clean Sb_Run220x', 'Sb_Run220x');
dropExternal('clean Sb_Run220y', 'Sb_Run220y');
dropExternal('clean Sb_Run220z', 'Sb_Run220z');
dropExternal('clean Sb_Run220r', 'Sb_Run220r');
dropExternal('clean Sb_Run220u', 'Sb_Run220u');
dropExternal('clean Sb_Run220n', 'Sb_Run220n');
dropExternal('clean Sb_Run220a', 'Sb_Run220a');
dropExternal('clean Sb_Run220b', 'Sb_Run220b');
dropExternal('clean Sb_Run220p', 'Sb_Run220p');
dropExternal('clean Sb_Run220h', 'Sb_Run220h');
