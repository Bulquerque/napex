@IsTest
private class Tst_LoadDataLeadCase {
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
    static void leads() {
        System.assertEquals('x', load(Lead.SObjectType, 'Sb_Csv_Leads', new Set<String>{ 'Company', 'LastName', 'Status', 'CleanStatus', 'IsUnreadByOwner', 'LastTransferDate', 'OwnerId', 'IsConverted', 'DoNotCall' }));
    }

    @IsTest
    static void cases() {
        System.assertEquals('x', load(Case.SObjectType, 'Sb_Csv_Cases', new Set<String>{ 'BusinessHoursId', 'IsClosed', 'IsClosedOnCreate', 'IsDeleted', 'IsEscalated', 'IsStopped', 'OwnerId', 'Priority', 'Status', 'Subject' }));
    }
}
