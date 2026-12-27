@IsTest
private class Tst_LoadDataSaves {
    private static final Set<String> TIMES = new Set<String>{ 'CreatedDate', 'LastModifiedDate', 'SystemModstamp', 'LastTransferDate' };

    private static String text(SObject row, String name, Object value) {
        if (value instanceof Id) {
            String type = String.valueOf(((Id) value).getSObjectType());
            return 'an Id of ' + (type.endsWith('__mdt') ? 'custom metadata' : type);
        }
        if (TIMES.contains(name) && ((Datetime) value).yearGmt() > 2020) {
            return 'now';
        }
        if (value instanceof Date) {
            return (Date) value == Date.today() ? 'today' : String.valueOf((Date) value);
        }
        if (value instanceof Datetime) {
            return ((Datetime) value).formatGmt('yyyy-MM-dd HH:mm:ss.SSS');
        }
        return row.Id != null && String.valueOf(value) == String.valueOf(row.Id).left(15) ? 'its Id' : String.valueOf(value);
    }

    private static String shown(List<SObject> rows, Set<String> only) {
        List<String> out = new List<String>();
        for (SObject row : rows) {
            List<String> parts = new List<String>();
            Map<String, Object> populated = row.getPopulatedFieldsAsMap();
            List<String> names = new List<String>(populated.keySet());
            names.sort();
            for (String name : names) {
                if (only == null || only.contains(name)) {
                    parts.add(name + '=' + text(row, name, populated.get(name)));
                }
            }
            out.add(String.join(parts, ', '));
        }
        return rows.size() + ' [' + String.join(out, ' / ') + ']';
    }

    private static String load(SObjectType type, String resource, Set<String> only) {
        try {
            return shown(Test.loadData(type, resource), only);
        } catch (Exception e) {
            return e.getTypeName() + ': ' + e.getMessage() + '|';
        }
    }

    @IsTest
    static void triggers() {
        String loaded = load(Sb_Stop__c.SObjectType, 'Sb_Csv_Pairs', new Set<String>{ 'Name', 'Mode__c', 'Note__c', 'Score__c' });
        System.assertEquals('x', loaded + ' ' + String.join(Sb_LoadLog.seen, '; ') + ' ' + Limits.getDmlStatements() + ' ' + Limits.getDmlRows());
    }

    @IsTest
    static void chunks() {
        Test.loadData(Sb_Stop__c.SObjectType, 'Sb_Csv_Many');
        System.assertEquals('x', String.join(Sb_LoadLog.seen, '; '));
    }

    @IsTest
    static void addError() {
        System.assertEquals('x', load(Sb_Stop__c.SObjectType, 'Sb_Csv_AddError', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void throws() {
        System.assertEquals('x', load(Sb_Stop__c.SObjectType, 'Sb_Csv_Throws', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void uncaughtThrow() {
        Test.loadData(Sb_Stop__c.SObjectType, 'Sb_Csv_Throws');
    }

    @IsTest
    static void flows() {
        String loaded = load(Account.SObjectType, 'Sb_Csv_Flowing', new Set<String>{ 'Name', 'Site', 'Description' });
        List<String> subjects = new List<String>();
        for (Task t : [SELECT Subject FROM Task]) {
            subjects.add(t.Subject);
        }
        System.assertEquals('x', loaded + ' ' + subjects);
    }

    @IsTest
    static void numbersStored() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Numbers');
        System.assertEquals('x', shown([SELECT Name, Score__c FROM Sb_Parent__c ORDER BY Name], new Set<String>{ 'Name', 'Score__c' }));
    }
}
