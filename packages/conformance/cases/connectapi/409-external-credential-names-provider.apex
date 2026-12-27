// How an external credential names an identity provider or an auth provider, and how a read shows it (card 174 Q83).
String mask(String s) {
    return s == null ? 'null' : s.replace(URL.getOrgDomainUrl().getHost(), '<host>').replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})(?=[A-Za-z0-9]*\\d{4})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>');
}
void said(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    System.debug(label + ': ' + e.getTypeName() + ': ' + mask(e.getMessage()) + code);
}
ConnectApi.ExternalAuthIdentityProviderInput provider(String name) {
    ConnectApi.ExternalAuthIdentityProviderInput i = new ConnectApi.ExternalAuthIdentityProviderInput();
    i.fullName = name;
    i.label = name;
    i.authenticationProtocol = ConnectApi.IdentityProviderAuthProtocol.OAuth;
    i.authenticationFlow = ConnectApi.IdentityProviderAuthFlow.AuthorizationCode;
    i.authorizeUrl = 'https://example.com/authorize';
    i.tokenUrl = 'https://example.com/token';
    return i;
}
void show(String label, ConnectApi.ExternalAuthIdentityProvider p) {
    System.debug(label + ': ' + mask(String.valueOf(p)));
}
void make(String label, ConnectApi.ExternalAuthIdentityProviderInput i) {
    try {
        show(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i));
    } catch (Exception e) {
        said(label, e);
    }
}
void get(String label, String name) {
    try {
        show(label, ConnectApi.NamedCredentials.getExternalAuthIdentityProvider(name));
    } catch (Exception e) {
        said(label, e);
    }
}
void drop(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalAuthIdentityProvider(name);
        System.debug(label + ': deleted');
    } catch (Exception e) {
        said(label, e);
    }
}
make('provider', provider('Sb_Idp409'));
// next transaction
String mask(String s) {
    return s == null ? 'null' : s.replace(URL.getOrgDomainUrl().getHost(), '<host>').replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})(?=[A-Za-z0-9]*\\d{4})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>');
}
void said(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    System.debug(label + ': ' + e.getTypeName() + ': ' + mask(e.getMessage()) + code);
}
ConnectApi.ExternalCredentialInput external(String name, String protocol, String providerType, String providerName) {
    ConnectApi.ExternalCredentialInput i = new ConnectApi.ExternalCredentialInput();
    i.developerName = name;
    i.masterLabel = name;
    i.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.valueOf(protocol);
    i.parameters = new List<ConnectApi.ExternalCredentialParameterInput>();
    if (providerType != null) {
        ConnectApi.ExternalCredentialParameterInput x = new ConnectApi.ExternalCredentialParameterInput();
        x.parameterType = ConnectApi.ExternalCredentialParameterType.valueOf(providerType);
        x.parameterName = providerType;
        x.parameterValue = providerName;
        i.parameters.add(x);
    }
    i.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>();
    for (String principal : new List<String>{ 'Sb_Named', 'Sb_Each' }) {
        ConnectApi.ExternalCredentialPrincipalInput p = new ConnectApi.ExternalCredentialPrincipalInput();
        p.principalName = principal;
        p.principalType = principal == 'Sb_Each' ? ConnectApi.CredentialPrincipalType.PerUserPrincipal : ConnectApi.CredentialPrincipalType.NamedPrincipal;
        p.sequenceNumber = i.principals.size() + 1;
        i.principals.add(p);
    }
    return i;
}
void makeExt(String label, ConnectApi.ExternalCredentialInput i) {
    try {
        ConnectApi.NamedCredentials.createExternalCredential(i);
        System.debug(label + ': created');
    } catch (Exception e) {
        said(label, e);
    }
}
void dropExt(String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
    } catch (Exception e) {
        said('drop ' + name, e);
    }
}
ConnectApi.ExternalCredentialInput i = external('Sb_Idp409Ec', 'OAuth', 'ExternalAuthIdentityProvider', 'Sb_Idp409');
makeExt('provider', i);
makeExt('other case', external('Sb_Idp409Lower', 'OAuth', 'ExternalAuthIdentityProvider', 'sb_idp409'));
i = external('Sb_Idp409Named', 'OAuth', 'ExternalAuthIdentityProvider', 'Sb_Idp409');
i.parameters[0].parameterName = 'Sb_AnyName';
makeExt('other parameter name', i);
makeExt('unknown provider', external('Sb_Idp409No', 'OAuth', 'ExternalAuthIdentityProvider', 'Sb_Idp409Nope'));
i = external('Sb_Idp409Bare', 'OAuth', 'ExternalAuthIdentityProvider', 'Sb_Idp409');
i.parameters[0].parameterName = null;
makeExt('no parameter name', i);
makeExt('no provider', external('Sb_Idp409Null', 'OAuth', 'ExternalAuthIdentityProvider', null));
makeExt('custom protocol', external('Sb_Idp409Custom', 'Custom', 'ExternalAuthIdentityProvider', 'Sb_Idp409'));
makeExt('auth provider', external('Sb_Idp409Auth', 'OAuth', 'AuthProvider', 'Sb_IdpAuth'));
makeExt('unknown auth provider', external('Sb_Idp409AuthNo', 'OAuth', 'AuthProvider', 'Sb_Idp409Nope'));
// next transaction
String mask(String s) {
    return s == null ? 'null' : s.replace(URL.getOrgDomainUrl().getHost(), '<host>').replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})(?=[A-Za-z0-9]*\\d{4})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>');
}
void said(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    System.debug(label + ': ' + e.getTypeName() + ': ' + mask(e.getMessage()) + code);
}
void showExt(String name) {
    try {
        ConnectApi.ExternalCredential c = ConnectApi.NamedCredentials.getExternalCredential(name);
        System.debug(name + ' status ' + c.authenticationStatus + ', variant ' + c.authenticationProtocolVariant);
        for (ConnectApi.ExternalCredentialParameter p : c.parameters) System.debug(name + ': ' + p.parameterType + ' | ' + p.parameterName + ' | ' + p.parameterValue + ' | ' + p.parameterDescription);
    } catch (Exception e) {
        said(name, e);
    }
}

for (String name : new List<String>{ 'Sb_Idp409Ec', 'Sb_Idp409Lower', 'Sb_Idp409Named', 'Sb_Idp409Bare', 'Sb_Idp409Null', 'Sb_Idp409Custom', 'Sb_Idp409Auth' }) showExt(name);
// next transaction
String mask(String s) {
    return s == null ? 'null' : s.replace(URL.getOrgDomainUrl().getHost(), '<host>').replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})(?=[A-Za-z0-9]*\\d{4})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>');
}
void said(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    System.debug(label + ': ' + e.getTypeName() + ': ' + mask(e.getMessage()) + code);
}
ConnectApi.ExternalAuthIdentityProviderInput provider(String name) {
    ConnectApi.ExternalAuthIdentityProviderInput i = new ConnectApi.ExternalAuthIdentityProviderInput();
    i.fullName = name;
    i.label = name;
    i.authenticationProtocol = ConnectApi.IdentityProviderAuthProtocol.OAuth;
    i.authenticationFlow = ConnectApi.IdentityProviderAuthFlow.AuthorizationCode;
    i.authorizeUrl = 'https://example.com/authorize';
    i.tokenUrl = 'https://example.com/token';
    return i;
}
void show(String label, ConnectApi.ExternalAuthIdentityProvider p) {
    System.debug(label + ': ' + mask(String.valueOf(p)));
}
void make(String label, ConnectApi.ExternalAuthIdentityProviderInput i) {
    try {
        show(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i));
    } catch (Exception e) {
        said(label, e);
    }
}
void get(String label, String name) {
    try {
        show(label, ConnectApi.NamedCredentials.getExternalAuthIdentityProvider(name));
    } catch (Exception e) {
        said(label, e);
    }
}
void drop(String label, String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalAuthIdentityProvider(name);
        System.debug(label + ': deleted');
    } catch (Exception e) {
        said(label, e);
    }
}
ConnectApi.ExternalCredentialInput external(String name, String protocol, String providerType, String providerName) {
    ConnectApi.ExternalCredentialInput i = new ConnectApi.ExternalCredentialInput();
    i.developerName = name;
    i.masterLabel = name;
    i.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.valueOf(protocol);
    i.parameters = new List<ConnectApi.ExternalCredentialParameterInput>();
    if (providerType != null) {
        ConnectApi.ExternalCredentialParameterInput x = new ConnectApi.ExternalCredentialParameterInput();
        x.parameterType = ConnectApi.ExternalCredentialParameterType.valueOf(providerType);
        x.parameterName = providerType;
        x.parameterValue = providerName;
        i.parameters.add(x);
    }
    i.principals = new List<ConnectApi.ExternalCredentialPrincipalInput>();
    for (String principal : new List<String>{ 'Sb_Named', 'Sb_Each' }) {
        ConnectApi.ExternalCredentialPrincipalInput p = new ConnectApi.ExternalCredentialPrincipalInput();
        p.principalName = principal;
        p.principalType = principal == 'Sb_Each' ? ConnectApi.CredentialPrincipalType.PerUserPrincipal : ConnectApi.CredentialPrincipalType.NamedPrincipal;
        p.sequenceNumber = i.principals.size() + 1;
        i.principals.add(p);
    }
    return i;
}
void makeExt(String label, ConnectApi.ExternalCredentialInput i) {
    try {
        ConnectApi.NamedCredentials.createExternalCredential(i);
        System.debug(label + ': created');
    } catch (Exception e) {
        said(label, e);
    }
}
void dropExt(String name) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential(name);
    } catch (Exception e) {
        said('drop ' + name, e);
    }
}
for (String name : new List<String>{ 'Ec', 'Lower', 'Named', 'No', 'Bare', 'Null', 'Custom', 'Auth', 'AuthNo' }) {
    try {
        ConnectApi.NamedCredentials.deleteExternalCredential('Sb_Idp409' + name);
    } catch (Exception e) {
    }
}
drop('provider', 'Sb_Idp409');
