// Which credential names a create takes: missing, unknown, duplicate, empty, a second create and an unknown provider (card 174 Q81).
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
for (Integer n = 1; n <= 16; n++) ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(provider('Sb_Idp407n' + n));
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
Integer n = 0;
for (String names : new List<String>{ 'clientId=a', 'clientSecret=a', 'clientId=a,clientSecret=b,sbOther=c', 'sbOther=c', 'clientId=a,clientId=b,clientSecret=c', 'clientId=,clientSecret=b', 'clientId=a,clientSecret=', 'clientId=<null>,clientSecret=b', 'clientId=a,clientSecret=<null>', '<null>=a', '=a', 'ClientID=a,CLIENTSECRET=b', 'client_id=a,client_secret=b' }) {
    n++;
    createc(names, 'Sb_Idp407n' + n, secrets(names.split(',')));
}
createc('empty list', 'Sb_Idp407n14', secrets(new List<String>()));
createc('null list', 'Sb_Idp407n14', new ConnectApi.ExternalAuthIdentityProviderCredentialsInput());
createc('null input', 'Sb_Idp407n14', null);
ConnectApi.ExternalAuthIdentityProviderCredentialsInput holed = secrets(new List<String>());
holed.credentials.add(null);
createc('null element', 'Sb_Idp407n14', holed);
createc('create for unknown', 'Sb_Idp407Nope', secrets(new List<String>{ 'clientId=a' }));
getc('get for unknown', 'Sb_Idp407Nope');
updatec('update for unknown', 'Sb_Idp407Nope', secrets(new List<String>{ 'clientId=a' }));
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
createc('create for empty name', '', secrets(new List<String>{ 'clientId=a' }));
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
getc('get for empty name', '');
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
updatec('update for empty name', '', secrets(new List<String>{ 'clientId=a' }));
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
createc('create for null name', null, secrets(new List<String>{ 'clientId=a' }));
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
getc('get for null name', null);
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
updatec('update for null name', null, secrets(new List<String>{ 'clientId=a' }));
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
createc('first', 'Sb_Idp407n15', secrets(new List<String>{ 'clientId=a', 'clientSecret=b' }));
createc('second same transaction', 'Sb_Idp407n15', secrets(new List<String>{ 'clientId=c', 'clientSecret=d' }));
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
createc('second next transaction', 'Sb_Idp407n15', secrets(new List<String>{ 'clientId=c', 'clientSecret=d' }));
getc('after refused', 'Sb_Idp407n15');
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
for (Integer n = 1; n <= 16; n++) drop('n' + n, 'Sb_Idp407n' + n);
