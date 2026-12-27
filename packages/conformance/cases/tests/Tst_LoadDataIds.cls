@IsTest
private class Tst_LoadDataIds {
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
        Test.loadData(Account.SObjectType, 'Sb_Csv_OtherOnes');
    }

    @IsTest
    static void realId() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_RealId', new Set<String>{ 'Id', 'Name' }));
    }

    @IsTest
    static void emptyId() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_EmptyId', new Set<String>{ 'Id', 'Name' }));
    }

    @IsTest
    static void twoIds() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_TwoIds', new Set<String>{ 'Id', 'Name' }));
    }

    @IsTest
    static void idCase() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_IdCase', new Set<String>{ 'Id', 'Name' }));
    }

    @IsTest
    static void selfAbove() {
        System.assertEquals('x', load(Sb_Wf__c.SObjectType, 'Sb_Csv_SelfAbove', new Set<String>{ 'Name', 'Parent__c' }));
    }

    @IsTest
    static void selfBelow() {
        System.assertEquals('x', load(Sb_Wf__c.SObjectType, 'Sb_Csv_SelfBelow', new Set<String>{ 'Name', 'Parent__c' }));
    }

    @IsTest
    static void noParent() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents');
        System.assertEquals('x', load(Sb_Child__c.SObjectType, 'Sb_Csv_NoParent', new Set<String>{ 'Kind__c', 'Parent__c' }));
    }

    @IsTest
    static void blankParent() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents');
        System.assertEquals('x', load(Sb_Child__c.SObjectType, 'Sb_Csv_BlankParent', new Set<String>{ 'Kind__c', 'Parent__c' }));
    }

    @IsTest
    static void orphan() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents');
        System.assertEquals('x', load(Sb_Child__c.SObjectType, 'Sb_Csv_Orphan', new Set<String>{ 'Kind__c', 'Parent__c' }));
    }

    @IsTest
    static void realParent() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents');
        System.assertEquals('x', load(Sb_Child__c.SObjectType, 'Sb_Csv_RealParent', new Set<String>{ 'Kind__c', 'Parent__c' }));
    }

    @IsTest
    static void realParent15() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents');
        System.assertEquals('x', load(Sb_Child__c.SObjectType, 'Sb_Csv_RealParent15', new Set<String>{ 'Kind__c', 'Parent__c' }));
    }

    @IsTest
    static void relName() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents');
        System.assertEquals('x', load(Sb_Child__c.SObjectType, 'Sb_Csv_RelName', new Set<String>{ 'Kind__c', 'Parent__c' }));
    }

    @IsTest
    static void children() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents');
        load(Sb_Child__c.SObjectType, 'Sb_Csv_Children', null);
        List<String> out = new List<String>();
        for (Sb_Child__c c : [SELECT Kind__c, Parent__r.Name FROM Sb_Child__c ORDER BY Kind__c]) {
            out.add(c.Kind__c + ' ' + c.Parent__r.Name);
        }
        System.assertEquals('x', String.join(out, ', '));
    }

    @IsTest
    static void selfNames() {
        load(Sb_Wf__c.SObjectType, 'Sb_Csv_SelfAbove', null);
        System.assertEquals('x', [SELECT Parent__r.Name FROM Sb_Wf__c WHERE Name = 'Under'].Parent__r?.Name);
    }

    @IsTest
    static void parentsTwice() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents');
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void sameIdOtherObject() {
        Test.loadData(Account.SObjectType, 'Sb_Csv_OtherOnes');
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void otherObjectsId() {
        Test.loadData(Account.SObjectType, 'Sb_Csv_OtherOnes');
        System.assertEquals('x', load(Sb_Child__c.SObjectType, 'Sb_Csv_Children', new Set<String>{ 'Kind__c', 'Parent__c' }));
    }

    @IsTest
    static void idFromSetup() {
        System.assertEquals('x', load(Account.SObjectType, 'Sb_Csv_OtherOnes', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void afterFailure() {
        load(Sb_Parent__c.SObjectType, 'Sb_Csv_TwoIds', null);
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void accountIdAsParent() {
        Test.loadData(Account.SObjectType, 'Sb_Csv_OtherOnes');
        System.assertEquals('x', load(Sb_Child__c.SObjectType, 'Sb_Csv_One', new Set<String>{ 'Kind__c', 'Parent__c' }));
    }

    @IsTest
    static void parentThenAccount() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents');
        Test.loadData(Account.SObjectType, 'Sb_Csv_OtherOnes');
        System.assertEquals('x', load(Sb_Child__c.SObjectType, 'Sb_Csv_One', new Set<String>{ 'Kind__c', 'Parent__c', 'Amount__c' }));
    }

    @IsTest
    static void setupId() {
        System.assertEquals('x', load(Contact.SObjectType, 'Sb_Csv_Person', new Set<String>{ 'LastName', 'AccountId' }));
    }

    @IsTest
    static void latestParent() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents');
        Id second = Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents')[0].Id;
        Test.loadData(Sb_Child__c.SObjectType, 'Sb_Csv_One');
        System.assertEquals('x', '' + ([SELECT Parent__c FROM Sb_Child__c].Parent__c == second));
    }
}
