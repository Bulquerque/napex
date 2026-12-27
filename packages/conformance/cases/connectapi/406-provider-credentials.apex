// The client id and secret of a provider: before any is stored, what a create and a read return, and their order (card 174 Q80).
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
make('provider', provider('Sb_Idp406'));
make('second', provider('Sb_Idp406Rev'));
// next transaction
String mask(String s) {
    return s == null ? 'null' : s.replace(URL.getOrgDomainUrl().getHost(), '<host>').replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})(?=[A-Za-z0-9]*\\d{4})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>');
}
void said(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    System.debug(label + ': ' + e.getTypeName() + ': ' + mask(e.getMessage()) + code);
}
ConnectApi.ExternalAuthIdentityProviderCredentialsInput secrets(List<String> pairs) {
    ConnectApi.ExternalAuthIdentityProviderCredentialsInput input = new ConnectApi.ExternalAuthIdentityProviderCredentialsInput();
    input.credentials = new List<ConnectApi.ExternalAuthIdentityProviderCredentialInput>();
    for (String pair : pairs) {
        ConnectApi.ExternalAuthIdentityProviderCredentialInput c = new ConnectApi.ExternalAuthIdentityProviderCredentialInput();
        c.credentialName = pair.substringBefore('=') == '<null>' ? null : pair.substringBefore('=');
        c.credentialValue = pair.substringAfter('=') == '<null>' ? null : pair.substringAfter('=');
        input.credentials.add(c);
    }
    return input;
}
void showc(String label, ConnectApi.ExternalAuthIdentityProviderCredentials c) {
    System.debug(label + ': ' + mask(String.valueOf(c)));
    System.debug(label + ' json: ' + mask(JSON.serialize(c)));
}
void createc(String label, String name, ConnectApi.ExternalAuthIdentityProviderCredentialsInput i) {
    try {
        showc(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProviderCredentials(name, i));
    } catch (Exception e) {
        said(label, e);
    }
}
void updatec(String label, String name, ConnectApi.ExternalAuthIdentityProviderCredentialsInput i) {
    try {
        showc(label, ConnectApi.NamedCredentials.updateExternalAuthIdentityProviderCredentials(name, i));
    } catch (Exception e) {
        said(label, e);
    }
}
void getc(String label, String name) {
    try {
        showc(label, ConnectApi.NamedCredentials.getExternalAuthIdentityProviderCredentials(name));
    } catch (Exception e) {
        said(label, e);
    }
}
getc('before any', 'Sb_Idp406');
createc('create', 'Sb_Idp406', secrets(new List<String>{ 'clientId=sb-dummy-id', 'clientSecret=sb-dummy-secret' }));
getc('same transaction', 'Sb_Idp406');
createc('secret first', 'Sb_Idp406Rev', secrets(new List<String>{ 'clientSecret=sb-dummy-secret', 'clientId=sb-dummy-id' }));
// next transaction
String mask(String s) {
    return s == null ? 'null' : s.replace(URL.getOrgDomainUrl().getHost(), '<host>').replaceAll('error \\d+-\\d+ \\(-?\\d+\\)', 'error N-N (N)').replaceAll('\\b(0[0-9A-Za-z]{2})(?=[A-Za-z0-9]*\\d{4})[0-9A-Za-z]{12}([0-9A-Za-z]{3})?\\b', '<$1>');
}
void said(String label, Exception e) {
    String code = e instanceof ConnectApi.ConnectApiException ? ' [' + ((ConnectApi.ConnectApiException) e).getErrorCode() + ']' : '';
    System.debug(label + ': ' + e.getTypeName() + ': ' + mask(e.getMessage()) + code);
}
ConnectApi.ExternalAuthIdentityProviderCredentialsInput secrets(List<String> pairs) {
    ConnectApi.ExternalAuthIdentityProviderCredentialsInput input = new ConnectApi.ExternalAuthIdentityProviderCredentialsInput();
    input.credentials = new List<ConnectApi.ExternalAuthIdentityProviderCredentialInput>();
    for (String pair : pairs) {
        ConnectApi.ExternalAuthIdentityProviderCredentialInput c = new ConnectApi.ExternalAuthIdentityProviderCredentialInput();
        c.credentialName = pair.substringBefore('=') == '<null>' ? null : pair.substringBefore('=');
        c.credentialValue = pair.substringAfter('=') == '<null>' ? null : pair.substringAfter('=');
        input.credentials.add(c);
    }
    return input;
}
void showc(String label, ConnectApi.ExternalAuthIdentityProviderCredentials c) {
    System.debug(label + ': ' + mask(String.valueOf(c)));
    System.debug(label + ' json: ' + mask(JSON.serialize(c)));
}
void createc(String label, String name, ConnectApi.ExternalAuthIdentityProviderCredentialsInput i) {
    try {
        showc(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProviderCredentials(name, i));
    } catch (Exception e) {
        said(label, e);
    }
}
void updatec(String label, String name, ConnectApi.ExternalAuthIdentityProviderCredentialsInput i) {
    try {
        showc(label, ConnectApi.NamedCredentials.updateExternalAuthIdentityProviderCredentials(name, i));
    } catch (Exception e) {
        said(label, e);
    }
}
void getc(String label, String name) {
    try {
        showc(label, ConnectApi.NamedCredentials.getExternalAuthIdentityProviderCredentials(name));
    } catch (Exception e) {
        said(label, e);
    }
}
getc('next transaction', 'Sb_Idp406');
getc('reversed', 'Sb_Idp406Rev');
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
drop('provider', 'Sb_Idp406');
drop('second', 'Sb_Idp406Rev');
