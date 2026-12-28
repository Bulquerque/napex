// put on a read-only blob field in a test class at API 67, the other side of case tests/Tst_PutReadOnlyBlob.
@IsTest
private class Tst_PutReadOnlyBlobAt67 {
    @IsTest
    static void shows() {
        String out = '';
        out += tried(new EventLogFile(), 'LogFile', Blob.valueOf('abc'));
        out += Sb_PutBlob55.run();
        System.assert(false, out);
    }

    @IsTest
    static void constructor() {
        EventLogFile r = new EventLogFile(LogFile = Blob.valueOf('abc'));
        System.assertEquals(Blob.valueOf('abc'), r.LogFile);
    }

    @IsTest
    static void assignment() {
        EventLogFile r = new EventLogFile();
        r.LogFile = Blob.valueOf('abc');
        System.assertEquals(Blob.valueOf('abc'), r.LogFile);
    }

    private static String tried(SObject r, String field, Object value) {
        try {
            Object old = r.put(field, value);
            return field + ' was ' + old + ' now ' + r.get(field) + ';';
        } catch (Exception e) {
            return field + ' ' + e.getTypeName() + ': ' + e.getMessage() + ';';
        }
    }
}
