// Both getters for names that name nothing (card 170 Q24).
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
read('Sb_Missing');
read('');
read('   ');
read(null);
read('a'.repeat(80));
read('a'.repeat(81));
read('Sb Missing!');
