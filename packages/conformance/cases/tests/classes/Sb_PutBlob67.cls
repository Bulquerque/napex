public class Sb_PutBlob67 {
    public static String run() {
        try {
            new EventLogFile().put('LogFile', Blob.valueOf('abc'));
            return 'ok';
        } catch (Exception e) {
            return e.getTypeName() + ': ' + e.getMessage();
        }
    }

    public static String through() {
        return Sb_PutBlob55.run();
    }
}
