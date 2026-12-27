// Parameters with sequence numbers: what a create and a read keep, and in which order (card 174 Q78).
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
    p.parameterType = ConnectApi.ExternalAuthIdentityProviderParamType.valueOf(type);
    p.parameterName = name;
    p.parameterValue = value;
    p.sequenceNumber = sequence;
    return p;
}
void showp(String label, ConnectApi.ExternalAuthIdentityProvider p) {
    System.debug(label + ': ' + p.parameters.size() + ' parameters');
    for (ConnectApi.ExternalAuthIdentityProviderParameter q : p.parameters) System.debug(label + ': ' + q.parameterType + ' | ' + q.parameterName + ' | ' + q.parameterValue + ' | ' + q.sequenceNumber);
}
void tryWith(String label, String suffix, List<ConnectApi.ExternalAuthIdentityProviderParameterInput> parameters) {
    ConnectApi.ExternalAuthIdentityProviderInput i = provider('Sb_Idp417' + suffix);
    i.parameters = parameters;
    try {
        showp(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i));
    } catch (Exception e) {
        said(label, e);
    }
}
tryWith('one AuthorizeRequestQueryParameter', 'n1', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('AuthorizeRequestQueryParameter', 'Sb_p', 'sb-value', 1) });
tryWith('one RefreshRequestBodyParameter', 'n2', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('RefreshRequestBodyParameter', 'Sb_p', 'sb-value', 1) });
tryWith('one RefreshRequestHttpHeader', 'n3', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('RefreshRequestHttpHeader', 'Sb_p', 'sb-value', 1) });
tryWith('one RefreshRequestQueryParameter', 'n4', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('RefreshRequestQueryParameter', 'Sb_p', 'sb-value', 1) });
tryWith('one TokenRequestBodyParameter', 'n5', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('TokenRequestBodyParameter', 'Sb_p', 'sb-value', 1) });
tryWith('one TokenRequestHttpHeader', 'n6', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('TokenRequestHttpHeader', 'Sb_p', 'sb-value', 1) });
tryWith('one TokenRequestQueryParameter', 'n7', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('TokenRequestQueryParameter', 'Sb_p', 'sb-value', 1) });
tryWith('one ManagedByComponent', 'n8', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('ManagedByComponent', 'Sb_p', 'sb-value', 1) });
tryWith('one ManagedByFeature', 'n9', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('ManagedByFeature', 'Sb_p', 'sb-value', 1) });
tryWith('one SfHttpRequestExtensionName', 'n10', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('SfHttpRequestExtensionName', 'Sb_p', 'sb-value', 1) });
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
ConnectApi.ExternalAuthIdentityProviderParameterInput param(String type, String name, String value, Integer sequence) {
    ConnectApi.ExternalAuthIdentityProviderParameterInput p = new ConnectApi.ExternalAuthIdentityProviderParameterInput();
    p.parameterType = ConnectApi.ExternalAuthIdentityProviderParamType.valueOf(type);
    p.parameterName = name;
    p.parameterValue = value;
    p.sequenceNumber = sequence;
    return p;
}
void showp(String label, ConnectApi.ExternalAuthIdentityProvider p) {
    System.debug(label + ': ' + p.parameters.size() + ' parameters');
    for (ConnectApi.ExternalAuthIdentityProviderParameter q : p.parameters) System.debug(label + ': ' + q.parameterType + ' | ' + q.parameterName + ' | ' + q.parameterValue + ' | ' + q.sequenceNumber);
}
void tryWith(String label, String suffix, List<ConnectApi.ExternalAuthIdentityProviderParameterInput> parameters) {
    ConnectApi.ExternalAuthIdentityProviderInput i = provider('Sb_Idp417' + suffix);
    i.parameters = parameters;
    try {
        showp(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i));
    } catch (Exception e) {
        said(label, e);
    }
}
tryWith('several', 'Many', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('TokenRequestHttpHeader', 'Sb_z', '1', 3), param('TokenRequestBodyParameter', 'Sb_b', '2', 1), param('AuthorizeRequestQueryParameter', 'Sb_y', '3', 2), param('TokenRequestHttpHeader', 'Sb_a', '4', 1), param('AuthorizeRequestQueryParameter', 'Sb_c', '5', 1), param('RefreshRequestBodyParameter', 'Sb_d', '6', 9), param('IdentityProviderOptions', 'PkceEnabled', 'true', null) });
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
ConnectApi.ExternalAuthIdentityProviderParameterInput param(String type, String name, String value, Integer sequence) {
    ConnectApi.ExternalAuthIdentityProviderParameterInput p = new ConnectApi.ExternalAuthIdentityProviderParameterInput();
    p.parameterType = ConnectApi.ExternalAuthIdentityProviderParamType.valueOf(type);
    p.parameterName = name;
    p.parameterValue = value;
    p.sequenceNumber = sequence;
    return p;
}
void showp(String label, ConnectApi.ExternalAuthIdentityProvider p) {
    System.debug(label + ': ' + p.parameters.size() + ' parameters');
    for (ConnectApi.ExternalAuthIdentityProviderParameter q : p.parameters) System.debug(label + ': ' + q.parameterType + ' | ' + q.parameterName + ' | ' + q.parameterValue + ' | ' + q.sequenceNumber);
}
void tryWith(String label, String suffix, List<ConnectApi.ExternalAuthIdentityProviderParameterInput> parameters) {
    ConnectApi.ExternalAuthIdentityProviderInput i = provider('Sb_Idp417' + suffix);
    i.parameters = parameters;
    try {
        showp(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i));
    } catch (Exception e) {
        said(label, e);
    }
}
tryWith('same name twice', 'Same', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('TokenRequestHttpHeader', 'Sb_p', '1', 1), param('TokenRequestHttpHeader', 'Sb_p', '2', 2) });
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
ConnectApi.ExternalAuthIdentityProviderParameterInput param(String type, String name, String value, Integer sequence) {
    ConnectApi.ExternalAuthIdentityProviderParameterInput p = new ConnectApi.ExternalAuthIdentityProviderParameterInput();
    p.parameterType = ConnectApi.ExternalAuthIdentityProviderParamType.valueOf(type);
    p.parameterName = name;
    p.parameterValue = value;
    p.sequenceNumber = sequence;
    return p;
}
void showp(String label, ConnectApi.ExternalAuthIdentityProvider p) {
    System.debug(label + ': ' + p.parameters.size() + ' parameters');
    for (ConnectApi.ExternalAuthIdentityProviderParameter q : p.parameters) System.debug(label + ': ' + q.parameterType + ' | ' + q.parameterName + ' | ' + q.parameterValue + ' | ' + q.sequenceNumber);
}
void tryWith(String label, String suffix, List<ConnectApi.ExternalAuthIdentityProviderParameterInput> parameters) {
    ConnectApi.ExternalAuthIdentityProviderInput i = provider('Sb_Idp417' + suffix);
    i.parameters = parameters;
    try {
        showp(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i));
    } catch (Exception e) {
        said(label, e);
    }
}
tryWith('same sequence twice', 'Seq', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('TokenRequestHttpHeader', 'Sb_p', '1', 1), param('TokenRequestHttpHeader', 'Sb_q', '2', 1) });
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
ConnectApi.ExternalAuthIdentityProviderParameterInput param(String type, String name, String value, Integer sequence) {
    ConnectApi.ExternalAuthIdentityProviderParameterInput p = new ConnectApi.ExternalAuthIdentityProviderParameterInput();
    p.parameterType = ConnectApi.ExternalAuthIdentityProviderParamType.valueOf(type);
    p.parameterName = name;
    p.parameterValue = value;
    p.sequenceNumber = sequence;
    return p;
}
void showp(String label, ConnectApi.ExternalAuthIdentityProvider p) {
    System.debug(label + ': ' + p.parameters.size() + ' parameters');
    for (ConnectApi.ExternalAuthIdentityProviderParameter q : p.parameters) System.debug(label + ': ' + q.parameterType + ' | ' + q.parameterName + ' | ' + q.parameterValue + ' | ' + q.sequenceNumber);
}
void tryWith(String label, String suffix, List<ConnectApi.ExternalAuthIdentityProviderParameterInput> parameters) {
    ConnectApi.ExternalAuthIdentityProviderInput i = provider('Sb_Idp417' + suffix);
    i.parameters = parameters;
    try {
        showp(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i));
    } catch (Exception e) {
        said(label, e);
    }
}
tryWith('sequence zero', 'Zero', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('TokenRequestHttpHeader', 'Sb_p', '1', 0) });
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
ConnectApi.ExternalAuthIdentityProviderParameterInput param(String type, String name, String value, Integer sequence) {
    ConnectApi.ExternalAuthIdentityProviderParameterInput p = new ConnectApi.ExternalAuthIdentityProviderParameterInput();
    p.parameterType = ConnectApi.ExternalAuthIdentityProviderParamType.valueOf(type);
    p.parameterName = name;
    p.parameterValue = value;
    p.sequenceNumber = sequence;
    return p;
}
void showp(String label, ConnectApi.ExternalAuthIdentityProvider p) {
    System.debug(label + ': ' + p.parameters.size() + ' parameters');
    for (ConnectApi.ExternalAuthIdentityProviderParameter q : p.parameters) System.debug(label + ': ' + q.parameterType + ' | ' + q.parameterName + ' | ' + q.parameterValue + ' | ' + q.sequenceNumber);
}
void tryWith(String label, String suffix, List<ConnectApi.ExternalAuthIdentityProviderParameterInput> parameters) {
    ConnectApi.ExternalAuthIdentityProviderInput i = provider('Sb_Idp417' + suffix);
    i.parameters = parameters;
    try {
        showp(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i));
    } catch (Exception e) {
        said(label, e);
    }
}
tryWith('sequence negative', 'Neg', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('TokenRequestHttpHeader', 'Sb_p', '1', -1) });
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
ConnectApi.ExternalAuthIdentityProviderParameterInput param(String type, String name, String value, Integer sequence) {
    ConnectApi.ExternalAuthIdentityProviderParameterInput p = new ConnectApi.ExternalAuthIdentityProviderParameterInput();
    p.parameterType = ConnectApi.ExternalAuthIdentityProviderParamType.valueOf(type);
    p.parameterName = name;
    p.parameterValue = value;
    p.sequenceNumber = sequence;
    return p;
}
void showp(String label, ConnectApi.ExternalAuthIdentityProvider p) {
    System.debug(label + ': ' + p.parameters.size() + ' parameters');
    for (ConnectApi.ExternalAuthIdentityProviderParameter q : p.parameters) System.debug(label + ': ' + q.parameterType + ' | ' + q.parameterName + ' | ' + q.parameterValue + ' | ' + q.sequenceNumber);
}
void tryWith(String label, String suffix, List<ConnectApi.ExternalAuthIdentityProviderParameterInput> parameters) {
    ConnectApi.ExternalAuthIdentityProviderInput i = provider('Sb_Idp417' + suffix);
    i.parameters = parameters;
    try {
        showp(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i));
    } catch (Exception e) {
        said(label, e);
    }
}
tryWith('no name', 'NoName', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('TokenRequestHttpHeader', null, 'v', 1) });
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
ConnectApi.ExternalAuthIdentityProviderParameterInput param(String type, String name, String value, Integer sequence) {
    ConnectApi.ExternalAuthIdentityProviderParameterInput p = new ConnectApi.ExternalAuthIdentityProviderParameterInput();
    p.parameterType = ConnectApi.ExternalAuthIdentityProviderParamType.valueOf(type);
    p.parameterName = name;
    p.parameterValue = value;
    p.sequenceNumber = sequence;
    return p;
}
void showp(String label, ConnectApi.ExternalAuthIdentityProvider p) {
    System.debug(label + ': ' + p.parameters.size() + ' parameters');
    for (ConnectApi.ExternalAuthIdentityProviderParameter q : p.parameters) System.debug(label + ': ' + q.parameterType + ' | ' + q.parameterName + ' | ' + q.parameterValue + ' | ' + q.sequenceNumber);
}
void tryWith(String label, String suffix, List<ConnectApi.ExternalAuthIdentityProviderParameterInput> parameters) {
    ConnectApi.ExternalAuthIdentityProviderInput i = provider('Sb_Idp417' + suffix);
    i.parameters = parameters;
    try {
        showp(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i));
    } catch (Exception e) {
        said(label, e);
    }
}
tryWith('no value', 'NoValue', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('TokenRequestHttpHeader', 'Sb_p', null, 1) });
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
ConnectApi.ExternalAuthIdentityProviderParameterInput param(String type, String name, String value, Integer sequence) {
    ConnectApi.ExternalAuthIdentityProviderParameterInput p = new ConnectApi.ExternalAuthIdentityProviderParameterInput();
    p.parameterType = ConnectApi.ExternalAuthIdentityProviderParamType.valueOf(type);
    p.parameterName = name;
    p.parameterValue = value;
    p.sequenceNumber = sequence;
    return p;
}
void showp(String label, ConnectApi.ExternalAuthIdentityProvider p) {
    System.debug(label + ': ' + p.parameters.size() + ' parameters');
    for (ConnectApi.ExternalAuthIdentityProviderParameter q : p.parameters) System.debug(label + ': ' + q.parameterType + ' | ' + q.parameterName + ' | ' + q.parameterValue + ' | ' + q.sequenceNumber);
}
void tryWith(String label, String suffix, List<ConnectApi.ExternalAuthIdentityProviderParameterInput> parameters) {
    ConnectApi.ExternalAuthIdentityProviderInput i = provider('Sb_Idp417' + suffix);
    i.parameters = parameters;
    try {
        showp(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i));
    } catch (Exception e) {
        said(label, e);
    }
}
tryWith('long value', 'Long', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('TokenRequestHttpHeader', 'Sb_p', 'a'.repeat(1100), 1) });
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
ConnectApi.ExternalAuthIdentityProviderParameterInput param(String type, String name, String value, Integer sequence) {
    ConnectApi.ExternalAuthIdentityProviderParameterInput p = new ConnectApi.ExternalAuthIdentityProviderParameterInput();
    p.parameterType = ConnectApi.ExternalAuthIdentityProviderParamType.valueOf(type);
    p.parameterName = name;
    p.parameterValue = value;
    p.sequenceNumber = sequence;
    return p;
}
void showp(String label, ConnectApi.ExternalAuthIdentityProvider p) {
    System.debug(label + ': ' + p.parameters.size() + ' parameters');
    for (ConnectApi.ExternalAuthIdentityProviderParameter q : p.parameters) System.debug(label + ': ' + q.parameterType + ' | ' + q.parameterName + ' | ' + q.parameterValue + ' | ' + q.sequenceNumber);
}
void tryWith(String label, String suffix, List<ConnectApi.ExternalAuthIdentityProviderParameterInput> parameters) {
    ConnectApi.ExternalAuthIdentityProviderInput i = provider('Sb_Idp417' + suffix);
    i.parameters = parameters;
    try {
        showp(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i));
    } catch (Exception e) {
        said(label, e);
    }
}
tryWith('option with sequence', 'OptSeq', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('IdentityProviderOptions', 'PkceEnabled', 'true', 4) });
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
ConnectApi.ExternalAuthIdentityProviderParameterInput param(String type, String name, String value, Integer sequence) {
    ConnectApi.ExternalAuthIdentityProviderParameterInput p = new ConnectApi.ExternalAuthIdentityProviderParameterInput();
    p.parameterType = ConnectApi.ExternalAuthIdentityProviderParamType.valueOf(type);
    p.parameterName = name;
    p.parameterValue = value;
    p.sequenceNumber = sequence;
    return p;
}
void showp(String label, ConnectApi.ExternalAuthIdentityProvider p) {
    System.debug(label + ': ' + p.parameters.size() + ' parameters');
    for (ConnectApi.ExternalAuthIdentityProviderParameter q : p.parameters) System.debug(label + ': ' + q.parameterType + ' | ' + q.parameterName + ' | ' + q.parameterValue + ' | ' + q.sequenceNumber);
}
void tryWith(String label, String suffix, List<ConnectApi.ExternalAuthIdentityProviderParameterInput> parameters) {
    ConnectApi.ExternalAuthIdentityProviderInput i = provider('Sb_Idp417' + suffix);
    i.parameters = parameters;
    try {
        showp(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i));
    } catch (Exception e) {
        said(label, e);
    }
}
tryWith('option other case', 'OptCase', new List<ConnectApi.ExternalAuthIdentityProviderParameterInput>{ param('IdentityProviderOptions', 'pkceenabled', 'TRUE', null) });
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
ConnectApi.ExternalAuthIdentityProviderParameterInput param(String type, String name, String value, Integer sequence) {
    ConnectApi.ExternalAuthIdentityProviderParameterInput p = new ConnectApi.ExternalAuthIdentityProviderParameterInput();
    p.parameterType = ConnectApi.ExternalAuthIdentityProviderParamType.valueOf(type);
    p.parameterName = name;
    p.parameterValue = value;
    p.sequenceNumber = sequence;
    return p;
}
void showp(String label, ConnectApi.ExternalAuthIdentityProvider p) {
    System.debug(label + ': ' + p.parameters.size() + ' parameters');
    for (ConnectApi.ExternalAuthIdentityProviderParameter q : p.parameters) System.debug(label + ': ' + q.parameterType + ' | ' + q.parameterName + ' | ' + q.parameterValue + ' | ' + q.sequenceNumber);
}
void tryWith(String label, String suffix, List<ConnectApi.ExternalAuthIdentityProviderParameterInput> parameters) {
    ConnectApi.ExternalAuthIdentityProviderInput i = provider('Sb_Idp417' + suffix);
    i.parameters = parameters;
    try {
        showp(label, ConnectApi.NamedCredentials.createExternalAuthIdentityProvider(i));
    } catch (Exception e) {
        said(label, e);
    }
}
for (String name : new List<String>{ 'Many', 'Same', 'Seq', 'OptSeq', 'OptCase' }) {
    try {
        showp('read ' + name, ConnectApi.NamedCredentials.getExternalAuthIdentityProvider('Sb_Idp417' + name));
    } catch (Exception e) {
        said('read ' + name, e);
    }
}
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
List<String> names = new List<String>{ 'Many', 'Same', 'Seq', 'Zero', 'Neg', 'NoName', 'NoValue', 'Long', 'OptSeq', 'OptCase' };
for (Integer n = 1; n <= 10; n++) names.add('n' + n);
for (String name : names) {
    try {
        ConnectApi.NamedCredentials.deleteExternalAuthIdentityProvider('Sb_Idp417' + name);
        System.debug('deleted ' + name);
    } catch (Exception e) {
    }
}
