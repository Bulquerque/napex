// Creating external credentials of Basic, OAuth client credentials, AwsSv4 and AwsSv4 with STS.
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
ConnectApi.ExternalCredentialInput basic = external('Sb_Run202b');
basic.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.Basic;
makeExternal('basic', basic);
ConnectApi.ExternalCredentialInput oauth = external('Sb_Run202o');
oauth.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.OAuth;
oauth.authenticationProtocolVariant = ConnectApi.CredentialAuthenticationProtocolVariant.ClientCredentialsClientSecret;
oauth.parameters = new List<ConnectApi.ExternalCredentialParameterInput>{ param(ConnectApi.ExternalCredentialParameterType.AuthProviderUrl, 'AuthProviderUrl', 'https://auth.example.com/token') };
makeExternal('oauth', oauth);
ConnectApi.ExternalCredentialInput aws = external('Sb_Run202a');
aws.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.AwsSv4;
aws.parameters = new List<ConnectApi.ExternalCredentialParameterInput>{ param(ConnectApi.ExternalCredentialParameterType.AuthParameter, 'AwsService', 's3'), param(ConnectApi.ExternalCredentialParameterType.AuthParameter, 'AwsRegion', 'eu-west-1') };
makeExternal('aws', aws);
ConnectApi.ExternalCredentialInput sts = external('Sb_Run202s');
sts.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.AwsSv4;
sts.authenticationProtocolVariant = ConnectApi.CredentialAuthenticationProtocolVariant.AwsSv4_STS;
sts.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>{ principal('Sb_P1', ConnectApi.CredentialPrincipalType.AwsStsPrincipal) };
sts.parameters = aws.parameters;
makeExternal('sts', sts);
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
readExternal('Sb_Run202b');
readExternal('Sb_Run202o');
readExternal('Sb_Run202a');
readExternal('Sb_Run202s');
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
dropExternal('clean Sb_Run202b', 'Sb_Run202b');
dropExternal('clean Sb_Run202o', 'Sb_Run202o');
dropExternal('clean Sb_Run202a', 'Sb_Run202a');
dropExternal('clean Sb_Run202s', 'Sb_Run202s');
