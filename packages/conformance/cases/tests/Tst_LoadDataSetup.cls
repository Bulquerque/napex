@IsTest
private class Tst_LoadDataSetup {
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

    @TestSetup
    static void setup() {
        Test.loadData(Sb_Setting__mdt.SObjectType, 'Sb_Csv_Meta');
        Test.loadData(Sb_NpspGroup__mdt.SObjectType, 'Sb_Csv_MetaGroups');
    }

    @IsTest
    static void metaKept() {
        List<String> names = new List<String>(Sb_Setting__mdt.getAll().keySet());
        names.sort();
        System.assertEquals('x', names + ' ' + [SELECT COUNT() FROM Sb_Setting__mdt]);
    }

    @IsTest
    static void metaIdKept() {
        System.assertEquals('x', load(Sb_NpspItem__mdt.SObjectType, 'Sb_Csv_MetaItems', new Set<String>{ 'DeveloperName' }));
    }

    @IsTest
    static void metaRolledBack() {
        Savepoint sp = Database.setSavepoint();
        Test.loadData(Sb_Setting__mdt.SObjectType, 'Sb_Csv_MetaMore');
        Integer loaded = [SELECT COUNT() FROM Sb_Setting__mdt];
        Database.rollback(sp);
        List<String> names = new List<String>(Sb_Setting__mdt.getAll().keySet());
        names.sort();
        System.assertEquals('x', loaded + ' ' + names + ' ' + [SELECT COUNT() FROM Sb_Setting__mdt]);
    }

    @IsTest
    static void metaById() {
        Id first = Test.loadData(Sb_Setting__mdt.SObjectType, 'Sb_Csv_MetaMore')[0].Id;
        System.assertEquals('x', Sb_Setting__mdt.getInstance(first)?.DeveloperName + ' ' + [SELECT DeveloperName FROM Sb_Setting__mdt WHERE Id = :first].DeveloperName);
    }
}
