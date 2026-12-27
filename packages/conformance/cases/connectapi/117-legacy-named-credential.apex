// What the getters, the list and SOQL do with a legacy named credential (card 170 Q25, Q28).
try {
    System.debug(ConnectApi.NamedCredentials.getNamedCredential('Sb_NamedLegacy'));
} catch (ConnectApi.ConnectApiException e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
    System.debug(e.getErrorCode());
}
try {
    System.debug(ConnectApi.NamedCredentials.getExternalCredential('Sb_NamedLegacy'));
} catch (ConnectApi.ConnectApiException e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
    System.debug(e.getErrorCode());
}
