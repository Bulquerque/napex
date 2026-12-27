public class Sb_TstCredCall {
    public static String fromTrigger;

    public static String get() {
        try {
            ConnectApi.NamedCredentials.getExternalCredential('Sb_TstUnknown');
            return 'worked, running test ' + Test.isRunningTest();
        } catch (Exception e) {
            return e.getTypeName() + ': ' + e.getMessage() + ', running test ' + Test.isRunningTest();
        }
    }
}
