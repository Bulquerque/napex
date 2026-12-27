// Refreshing a deployed OAuth credential whose provider was never given a client id: named, unknown and per-user principals, and after DML.
ConnectApi.CredentialInput input = new ConnectApi.CredentialInput();
input.externalCredential = 'Sb_RefHeldOauth';
input.authenticationProtocol = ConnectApi.CredentialAuthenticationProtocol.OAuth;
input.credentials = new Map<String, ConnectApi.CredentialValueInput>();
for (String probe : new List<String>{ 'named', 'named unknown', 'per user', 'after dml' }) {
    input.principalName = probe == 'per user' ? 'Sb_RefPerUser' : probe == 'named unknown' ? 'Sb_Nope' : 'Sb_RefNamed';
    input.principalType = probe == 'per user' ? ConnectApi.CredentialPrincipalType.PerUserPrincipal : ConnectApi.CredentialPrincipalType.NamedPrincipal;
    if (probe == 'after dml') insert new Account(Name = 'Sb_Ref506');
    Integer before = Limits.getDmlStatements();
    try {
        ConnectApi.Credential result = ConnectApi.NamedCredentials.createCredential(input, ConnectApi.CreateCredentialAction.Refresh);
        System.debug(probe + ': returned ' + result.authenticationStatus);
    } catch (ConnectApi.ConnectApiException e) {
        System.debug(probe + ': ' + e.getMessage() + ' [' + e.getErrorCode() + ']');
    }
    System.debug(probe + ' statements ' + (Limits.getDmlStatements() - before));
}
delete [SELECT Id FROM Account WHERE Name = 'Sb_Ref506'];
