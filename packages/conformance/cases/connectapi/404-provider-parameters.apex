// Parameters of every type: order, sequence numbers and the identity provider options (card 174 Q78).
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
ConnectApi.ExternalAuthIdentityProviderParameterInput param(String type, String name, String value, Integer sequence) {
    ConnectApi.ExternalAuthIdentityProviderParameterInput p = new ConnectApi.ExternalAuthIdentityProviderParameterInput();
    if (type != null) p.parameterType = ConnectApi.ExternalAuthIdentityProviderParamType.valueOf(type);
    p.parameterName = name;
    p.parameterValue = value;
    p.sequenceNumber = sequence;
    return p;
}
void tryWith(String label, String suffix, List<ConnectApi.ExternalAuthIdentityProviderParameterInput> parameters) {
    ConnectApi.ExternalAuthIdentityProviderInput i = provider('Sb_Idp404' + suffix);
    i.parameters = parameters;
    try {
        ConnectApi.ExternalAuthIdentityProvider p = ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i);
        System.debug(label + ': ' + p.parameters.size() + ' parameters');
        for (Object one : p.parameters) System.debug(label + ': ' + one);
    } catch (Exception e) {
        said(label, e);
    }
}
for (Object type : ConnectApi.ExternalAuthIdentityProviderParamType.values()) System.debug('type ' + type);
Integer n = 0;
for (ConnectApi.ExternalAuthIdentityProviderParamType type : ConnectApi.ExternalAuthIdentityProviderParamType.values()) {
    n++;
    tryWith('one ' + type.name(), 'One' + n, new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param(type.name(), 'Sb_p', 'sb-value', null) });
}
tryWith('several', 'Many', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{
    param('TokenRequestHttpHeader', 'Sb_z', '1', 3),
    param('TokenRequestBodyParameter', 'Sb_b', '2', null),
    param('AuthorizeRequestQueryParameter', 'Sb_y', '3', 2),
    param('TokenRequestHttpHeader', 'Sb_a', '4', 1),
    param('AuthorizeRequestQueryParameter', 'Sb_c', '5', null),
    param('RefreshRequestBodyParameter', 'Sb_d', '6', 9)
});
for (String name : new List<String>{ 'PkceEnabled', 'UserInfoEnabled', 'Scope', 'RequireMfa', 'UsePkce', 'PkceRequired' }) {
    tryWith('option ' + name, 'O' + name, new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('IdentityProviderOptions', name, 'true', null) });
}
tryWith('option false', 'Off', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('IdentityProviderOptions', 'PkceEnabled', 'false', null) });
tryWith('option bad value', 'Bad', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('IdentityProviderOptions', 'PkceEnabled', 'sb', null) });
tryWith('no type', 'NoType', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param(null, 'Sb_p', 'v', null) });
tryWith('no name', 'NoName', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('TokenRequestHttpHeader', null, 'v', null) });
tryWith('no value', 'NoValue', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('TokenRequestHttpHeader', 'Sb_p', null, null) });
tryWith('same twice', 'Same', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('TokenRequestHttpHeader', 'Sb_p', '1', null), param('TokenRequestHttpHeader', 'Sb_p', '2', null) });
tryWith('null element', 'NullEl', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ null });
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
get('several', 'Sb_Idp404Many');
get('option', 'Sb_Idp404OPkceEnabled');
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
List<String> names = new List<String>{ 'Many', 'Off', 'Bad', 'NoType', 'NoName', 'NoValue', 'Same', 'NullEl' };
for (String name : new List<String>{ 'PkceEnabled', 'UserInfoEnabled', 'Scope', 'RequireMfa', 'UsePkce', 'PkceRequired' }) names.add('O' + name);
for (Integer n = 1; n <= 20; n++) names.add('One' + n);
for (String name : names) {
    try {
        ConnectApi.NamedCredentials.deleteExternalAuthIdentityProvider('Sb_Idp404' + name);
    } catch (Exception e) {
    }
}
