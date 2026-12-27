// Which input types JSON.deserialize takes at the top level, and what unknown keys and odd values do.
void shows(String body, String name, Boolean strict) {
    Type type = Type.forName('ConnectApi.' + name);
    try {
        Object made = strict ? JSON.deserializeStrict(body, type) : JSON.deserialize(body, type);
        System.debug(name + ': ' + made);
    } catch (Exception e) {
        System.debug(name + ': ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
for (String name : new List<String>{ 'CredentialInput', 'CredentialValueInput', 'CredentialCustomHeaderInput', 'ExternalCredentialInput', 'ExternalCredentialParameterInput', 'ExternalCredentialPrincipalInput', 'NamedCredentialInput', 'NamedCredentialCalloutOptionsInput', 'NamedCredentialParameterInput', 'OAuthCredentialAuthUrlInput', 'ExternalAuthIdentityProviderInput', 'ExternalAuthIdentityProviderCredentialsInput', 'ExternalAuthIdentityProviderCredentialInput', 'ExternalAuthIdentityProviderParameterInput', 'NetworkConnectionInput' }) {
    shows('{}', name, false);
    shows('{"nope":1}', name, false);
    shows('{"nope":1}', name, true);
}
shows('null', 'CredentialInput', false);
shows('{"principalType":null,"principalName":1}', 'CredentialInput', false);
shows('{"PRINCIPALNAME":"x"}', 'CredentialInput', false);
shows('{"credentials":{"a":{"nope":1,"revision":"3","encrypted":"TRUE"}}}', 'CredentialInput', false);
shows('{"credentials":{"a":{"nope":1}}}', 'CredentialInput', true);
shows('[{}]', 'CredentialInput', false);
try { System.debug(JSON.deserialize('[{}]', List<ConnectApi.CredentialInput>.class)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(JSON.deserialize('{}', ConnectApi.CredentialPrincipalType.class)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(JSON.deserialize('"namedPrincipal"', ConnectApi.CredentialPrincipalType.class)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
