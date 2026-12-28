// put on read-only fields in a test class at API 55: SObjectFabricator sets EventLogFile.LogFile on a record JSON.deserialize built.
@IsTest
private class Tst_PutReadOnlyBlob {
    @IsTest
    static void onNew() {
        SObject r = new EventLogFile();
        r.put('LogFile', Blob.valueOf('abc'));
        System.assertEquals(Blob.valueOf('abc'), ((EventLogFile)r).LogFile);
    }

    @IsTest
    static void onDeserialized() {
        SObject r = (SObject)JSON.deserialize(JSON.serialize(new Map<String, Object>()), EventLogFile.class);
        r.put(EventLogFile.LogFile, Blob.valueOf('abc'));
        System.assertEquals(Blob.valueOf('abc'), ((EventLogFile)r).LogFile);
        System.assert(false, String.valueOf(r) + ' ' + JSON.serialize(r));
    }

    @IsTest
    static void accepted() {
        String out = '';
        out += tried(new EventLogFile(), 'LogFile', Blob.valueOf('abc'));
        out += tried(new EventLogFile(), 'LogFile', null);
        out += tried(new EventLogFile(), 'logfile', Blob.valueOf('abc'));
        out += tried(new EventLogFile(), 'EventType', 'Login');
        out += tried(new EventLogFile(), 'LogDate', Datetime.newInstanceGmt(2020, 1, 2, 3, 4, 5));
        out += tried(new EventLogFile(), 'LogFileLength', 5);
        out += tried(new EventLogFile(), 'LogFileContentType', 'text/csv');
        out += tried(new EventLogFile(), 'ApiVersion', 55);
        System.assert(false, out);
    }

    @IsTest
    static void wrongValue() {
        String out = '';
        out += tried(new EventLogFile(), 'LogFile', 'abc');
        out += tried(new EventLogFile(), 'LogDate', 'today');
        System.assert(false, out);
    }

    @IsTest
    static void refused() {
        String out = '';
        out += tried(new EventLogFile(), 'Sequence', null);
        out += tried(new EventLogFile(), 'Interval', null);
        out += tried(new EventLogFile(), 'LogFileFieldNames', null);
        out += tried(new EventLogFile(), 'LogFileFieldTypes', null);
        out += tried(new EventLogFile(), 'IsDeleted', null);
        out += tried(new EventLogFile(), 'CreatedDate', null);
        out += tried(new EventLogFile(), 'CreatedById', null);
        out += tried(new EventLogFile(), 'LastModifiedDate', null);
        out += tried(new EventLogFile(), 'LastModifiedById', null);
        out += tried(new EventLogFile(), 'SystemModstamp', null);
        System.assert(false, out);
    }

    @IsTest
    static void otherObjects() {
        String out = '';
        out += tried(new Account(), 'CreatedDate', null);
        out += tried(new Account(), 'IsDeleted', true);
        out += tried(new Sb_Child__c(), 'Doubled__c', 5);
        out += tried(new Sb_Child__c(), 'Name', 'x');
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

    @IsTest
    static void throughNewerClasses() {
        String out = '';
        out += Sb_PutBlob55.run();
        out += ' ' + Sb_PutBlob67.run();
        out += ' ' + Sb_PutBlob67.through();
        System.assert(false, out);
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
