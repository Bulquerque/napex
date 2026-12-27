// Reading and deleting unknown, empty and null names, and deleting a provider an external credential uses (card 174 Q79).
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
get('get Sb_Idp405Nope', 'Sb_Idp405Nope');
drop('delete Sb_Idp405Nope', 'Sb_Idp405Nope');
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
get('get empty', '');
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
drop('delete empty', '');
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
get('get space', ' ');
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
drop('delete space', ' ');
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
get('get bad name', 'Sb bad name');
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
drop('delete bad name', 'Sb bad name');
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
get('get null', null);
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
drop('delete null', null);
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
make('provider', provider('Sb_Idp405'));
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
makeExt('external', external('Sb_Idp405Ec', 'OAuth', 'ExternalAuthIdentityProvider', 'Sb_Idp405'));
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
drop('in use', 'Sb_Idp405');
get('after refused delete', 'Sb_Idp405');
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
dropExt('Sb_Idp405Ec');
drop('unused', 'Sb_Idp405');
get('deleted', 'Sb_Idp405');
drop('twice', 'Sb_Idp405');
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
get('next transaction', 'Sb_Idp405');
