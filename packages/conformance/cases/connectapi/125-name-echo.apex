// What each getter gives back for a name in another letter case (card 170 Q24).
String masked(Object o) {
    if (o == null) return 'null';
    return String.valueOf(o).replaceAll('\\b(0[0-9A-Za-z]{2})[0-9A-Za-z]{15}\\b', '<$1:18>');
}
System.debug(masked(ConnectApi.NamedCredentials.getExternalCredential('SB_CREDBASIC')));
System.debug(masked(ConnectApi.NamedCredentials.getNamedCredential('sb_namedbare')));
System.debug(masked(ConnectApi.NamedCredentials.getExternalCredential('sb_credbasic').equals(ConnectApi.NamedCredentials.getExternalCredential('Sb_CredBasic'))));
