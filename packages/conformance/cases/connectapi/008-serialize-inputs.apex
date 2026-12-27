// What JSON.serialize does with an input, alone and inside a list or map.
void shows(Object value) {
    try {
        System.debug(JSON.serialize(value));
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
}
ConnectApi.CredentialValueInput v = new ConnectApi.CredentialValueInput();
shows(v);
v.value = 'sb-dummy';
shows(v);
shows(new List<Object>{ v });
shows(new Map<String, Object>{ 'k' => v });
shows(new ConnectApi.NamedCredentialInput());
shows(ConnectApi.CredentialPrincipalType.NamedPrincipal);
shows(new List<ConnectApi.CalloutStatus>{ ConnectApi.CalloutStatus.Enabled, null });
try {
    System.debug(JSON.serialize(v, true));
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
try {
    System.debug(JSON.serializePretty(v));
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
