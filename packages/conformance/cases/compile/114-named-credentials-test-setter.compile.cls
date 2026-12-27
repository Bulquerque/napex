// ConnectApi.NamedCredentials has no setTest method, and a @TestSetup class takes no SeeAllData: the problems the compiler gives.
public class Sb_NcSetter {
    public static void run() {
        ConnectApi.NamedCredentials.setTestGetNamedCredential('Sb_TstUnknown', new ConnectApi.NamedCredential());
    }
}
// next class
public class Sb_NcSetterList {
    public static void run() {
        ConnectApi.NamedCredentials.setTestGetExternalCredentials(new ConnectApi.ExternalCredentialList());
    }
}
// next class
@IsTest
private class Sb_NcSetupSeeAll {
    @TestSetup
    static void setup() {
    }

    @IsTest(SeeAllData=true)
    static void reads() {
    }
}
// next class
@IsTest(SeeAllData=true)
private class Sb_NcSetupSeeAllClass {
    @TestSetup
    static void setup() {
    }

    @IsTest
    static void reads() {
    }
}
