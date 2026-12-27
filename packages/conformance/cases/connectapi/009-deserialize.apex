// What JSON.deserialize and deserializeStrict do into an input and into an output outside a test.
void shows(String body, Type type, Boolean strict) {
    try {
        Object made = strict ? JSON.deserializeStrict(body, type) : JSON.deserialize(body, type);
        System.debug(made);
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
}
for (Boolean strict : new List<Boolean>{ false, true }) {
    shows('{"value":"sb-dummy","encrypted":true,"revision":3}', ConnectApi.CredentialValueInput.class, strict);
    shows('{}', ConnectApi.CredentialValueInput.class, strict);
    shows('{"externalCredential":"Sb_Ec","principalType":"NamedPrincipal","credentials":{"a":{"value":"x"}}}', ConnectApi.CredentialInput.class, strict);
    shows('{"developerName":"Sb_Ec","parameters":[{"parameterName":"p","parameterType":"AuthParameter"}]}', ConnectApi.ExternalCredentialInput.class, strict);
    shows('{"nope":1,"value":"x"}', ConnectApi.CredentialValueInput.class, strict);
    shows('{"principalType":"Nope"}', ConnectApi.CredentialInput.class, strict);
    shows('{"principalType":"namedprincipal"}', ConnectApi.CredentialInput.class, strict);
    shows('{"developerName":"Sb_Ec"}', ConnectApi.ExternalCredential.class, strict);
    shows('{}', ConnectApi.NotFoundException.class, strict);
}
