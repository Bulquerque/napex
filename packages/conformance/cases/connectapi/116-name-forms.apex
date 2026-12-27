// Both getters for other forms of a name that exists: letter case, spaces, namespace, label (card 170 Q24).
void read(String name) {
    System.debug('[' + name + ']');
    try {
        System.debug(ConnectApi.NamedCredentials.getExternalCredential(name).developerName);
    } catch (Exception e) {
        report(e);
    }
    try {
        System.debug(ConnectApi.NamedCredentials.getNamedCredential(name).developerName);
    } catch (Exception e) {
        report(e);
    }
}
void report(Exception e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
    if (e instanceof ConnectApi.ConnectApiException) {
        System.debug(((ConnectApi.ConnectApiException) e).getErrorCode());
    }
}
read('sb_credcustom');
read('SB_NAMEDFULL');
read(' Sb_CredCustom ');
read(' Sb_NamedFull ');
read('c__Sb_CredCustom');
read('c__Sb_NamedFull');
read('sbns__Sb_CredCustom');
read('Sb CredCustom');
read('Sb NamedFull');
read('callout:Sb_NamedFull');
