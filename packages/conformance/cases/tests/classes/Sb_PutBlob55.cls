public class Sb_PutBlob55 {
    public static String run() {
        try {
            new EventLogFile().put('LogFile', Blob.valueOf('abc'));
            return 'ok';
        } catch (Exception e) {
            return e.getTypeName() + ': ' + e.getMessage();
        }
    }
}
