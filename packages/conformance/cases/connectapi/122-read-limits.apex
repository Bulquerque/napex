// Which limits each read counts against (card 170 Q31).
void used() {
    System.debug(Limits.getQueries() + ' ' + Limits.getQueryRows() + ' ' + Limits.getDmlStatements() + ' ' + Limits.getDmlRows() + ' ' + Limits.getCallouts());
}
used();
ConnectApi.NamedCredentials.getExternalCredential('Sb_CredCustom');
used();
ConnectApi.NamedCredentials.getNamedCredential('Sb_NamedFull');
used();
ConnectApi.NamedCredentials.getExternalCredentials();
used();
