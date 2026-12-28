public class Sb_PutBlobOld {
    public static void run() {
        try {
            SObject r = new EventLogFile();
            r.put('LogFile', Blob.valueOf('abc'));
            System.debug('put new ok ' + r.get('LogFile'));
        } catch (Exception ex) {
            System.debug('put new -> ' + ex.getTypeName() + ': ' + ex.getMessage());
        }
        try {
            SObject r = (SObject)JSON.deserialize('{}', EventLogFile.class);
            r.put(EventLogFile.LogFile, Blob.valueOf('abc'));
            System.debug('put json ok ' + (((EventLogFile)r).LogFile == Blob.valueOf('abc')));
            System.debug(r);
            System.debug(JSON.serialize(r));
        } catch (Exception ex) {
            System.debug('put json -> ' + ex.getTypeName() + ': ' + ex.getMessage());
        }
        try {
            SObject r = new EventLogFile();
            r.put('LogDate', Datetime.newInstanceGmt(2020, 1, 1));
            System.debug('put LogDate ok ' + r.get('LogDate'));
        } catch (Exception ex) {
            System.debug('put LogDate -> ' + ex.getTypeName() + ': ' + ex.getMessage());
        }
        try {
            SObject r = new EmailCapture();
            r.put('RawMessage', Blob.valueOf('abc'));
            System.debug('put RawMessage ok');
        } catch (Exception ex) {
            System.debug('put RawMessage -> ' + ex.getTypeName() + ': ' + ex.getMessage());
        }
        try {
            SObject r = new Account();
            r.put('CreatedDate', null);
            System.debug('put CreatedDate ok');
        } catch (Exception ex) {
            System.debug('put CreatedDate -> ' + ex.getTypeName() + ': ' + ex.getMessage());
        }
        try {
            EventLogFile e = new EventLogFile();
            e.LogFile = Blob.valueOf('abc');
            System.debug('assign ok ' + (e.LogFile == Blob.valueOf('abc')));
            System.debug(e);
        } catch (Exception ex) {
            System.debug('assign -> ' + ex.getTypeName() + ': ' + ex.getMessage());
        }
        try {
            EventLogFile e = new EventLogFile(LogFile = Blob.valueOf('abc'));
            System.debug('ctor ok ' + (e.LogFile == Blob.valueOf('abc')));
        } catch (Exception ex) {
            System.debug('ctor -> ' + ex.getTypeName() + ': ' + ex.getMessage());
        }
    }
}
