// What getBuildVersion gives on an output built with new, by the API version of the class that builds it.
@IsTest
private class Tst_ConnectApiBuildVersion {
    @IsTest
    static void ownVersion() {
        List<String> out = new List<String>();
        out.add('' + new ConnectApi.NamedCredential().getBuildVersion());
        out.add('' + new ConnectApi.CredentialValue().getBuildVersion());
        System.assertEquals('', String.join(out, '\n'));
    }

    @IsTest
    static void olderClasses() {
        List<String> out = new List<String>();
        out.add('' + Sb_ConnectApiAt58.built());
        out.add('' + Sb_ConnectApiAt65.built());
        System.assertEquals('', String.join(out, '\n'));
    }
}
