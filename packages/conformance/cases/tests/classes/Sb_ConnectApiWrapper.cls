public class Sb_ConnectApiWrapper {
    public ConnectApi.NamedCredential fetch(String developerName) {
        return ConnectApi.NamedCredentials.getNamedCredential(developerName);
    }
}
