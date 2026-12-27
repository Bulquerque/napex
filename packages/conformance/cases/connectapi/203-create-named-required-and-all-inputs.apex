// What the org fills into a named credential created with the required inputs only and with every input.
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
makeExternal('ec', external('Sb_Run203'));
ConnectApi.NamedCredentialInput least = new ConnectApi.NamedCredentialInput();
least.developerName = 'Sb_Run203a';
least.masterLabel = 'Sb_Run203a label';
least.type = ConnectApi.NamedCredentialType.SecuredEndpoint;
least.calloutUrl = 'https://api.example.com';
least.externalCredentials = named('x', 'Sb_Run203').externalCredentials;
makeNamed('least', least);
least.developerName = 'Sb_Run203b';
least.masterLabel = 'Sb_Run203b label';
least.calloutOptions = new ConnectApi.NamedCredentialCalloutOptionsInput();
makeNamed('empty options', least);
ConnectApi.NamedCredentialInput all = named('Sb_Run203c', 'Sb_Run203');
all.description = 'about <this> & that';
all.calloutUrl = 'https://api.example.com:8443/base/path?q=1';
all.calloutOptions.allowMergeFieldsInBody = true;
all.calloutOptions.allowMergeFieldsInHeader = true;
all.calloutOptions.generateAuthorizationHeader = false;
ConnectApi.CredentialCustomHeaderInput h = new ConnectApi.CredentialCustomHeaderInput();
h.headerName = 'X-Sb';
h.headerValue = 'sb-value';
h.sequenceNumber = 1;
all.customHeaders = new List<ConnectApi.CredentialCustomHeaderInput>{ h };
ConnectApi.NamedCredentialParameterInput p = new ConnectApi.NamedCredentialParameterInput();
p.parameterType = ConnectApi.NamedCredentialParameterType.AllowedManagedPackageNamespaces;
p.parameterName = 'Sb_Namespace';
p.parameterValue = 'sbns';
p.parameterDescription = 'a namespace';
all.parameters = new List<ConnectApi.NamedCredentialParameterInput>{ p };
makeNamed('all', all);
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
readNamed('Sb_Run203a');
readNamed('Sb_Run203c');
readExternal('Sb_Run203');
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
dropNamed('clean Sb_Run203a', 'Sb_Run203a');
dropNamed('clean Sb_Run203b', 'Sb_Run203b');
dropNamed('clean Sb_Run203c', 'Sb_Run203c');
dropExternal('clean Sb_Run203', 'Sb_Run203');
