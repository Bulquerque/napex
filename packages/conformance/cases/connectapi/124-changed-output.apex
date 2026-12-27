// Whether changing a returned output or its lists changes what the next read returns (card 170 Q32).
void attempt(Integer step, ConnectApi.ExternalCredential e) {
    try {
        if (step == 0) e.masterLabel = 'changed';
        if (step == 1) e.principals[0].principalName = 'changed';
        if (step == 2) e.principals.clear();
        if (step == 3) e.customHeaders.remove(0);
        if (step == 4) e.parameters.add(new ConnectApi.ExternalCredentialParameter());
        System.debug('done ' + step);
    } catch (Exception ex) {
        System.debug(ex.getTypeName() + ' ' + ex.getMessage());
    }
}
ConnectApi.ExternalCredential e = ConnectApi.NamedCredentials.getExternalCredential('Sb_CredOrder');
for (Integer step = 0; step < 5; step++) attempt(step, e);
System.debug(e.masterLabel + ' ' + e.principals.size() + ' ' + e.customHeaders.size() + ' ' + e.parameters.size());
ConnectApi.ExternalCredential again = ConnectApi.NamedCredentials.getExternalCredential('Sb_CredOrder');
System.debug(again.masterLabel + ' ' + again.principals.size() + ' ' + again.customHeaders.size() + ' ' + again.parameters.size() + ' ' + again.principals[0].principalName);
System.debug(again == e);
ConnectApi.NamedCredential c = ConnectApi.NamedCredentials.getNamedCredential('Sb_NamedOrder');
try {
    c.calloutUrl = 'https://changed.example.com';
} catch (Exception ex) {
    System.debug(ex.getTypeName() + ' ' + ex.getMessage());
}
c.customHeaders.clear();
System.debug(c.customHeaders.size() + ' ' + ConnectApi.NamedCredentials.getNamedCredential('Sb_NamedOrder').customHeaders.size());
