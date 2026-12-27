@IsTest
private class Tst_LoadData {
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
    static void types() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Types', null));
    }

    @IsTest
    static void accounts() {
        System.assertEquals('x', load(Account.SObjectType, 'Sb_Csv_Accounts', null));
    }

    @IsTest
    static void case() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Case', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void crlf() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Crlf', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void noEnd() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_NoEnd', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void blank() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Blank', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void blankFirst() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_BlankFirst', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void commas() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Commas', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void spaces() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Spaces', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void header() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Header', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void empty() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Empty', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void long() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Long', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void longBlank() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_LongBlank', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void short() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Short', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void twice() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Twice', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void unclosed() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Unclosed', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void longAfterBreak() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_LongAfterBreak', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void blankLong() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_BlankLong', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void badThenLong() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_BadThenLong', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void badThenOpen() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_BadThenOpen', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void fieldThenOpen() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_FieldThenOpen', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void bom() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Bom', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void quotes() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Quotes', new Set<String>{ 'Name', 'Tier__c' }));
    }

    @IsTest
    static void quoteKept() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_QuoteKept', new Set<String>{ 'Name', 'Tier__c' }));
    }

    @IsTest
    static void quoteLate() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_QuoteLate', new Set<String>{ 'Name', 'Tier__c' }));
    }

    @IsTest
    static void quoteSpace() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_QuoteSpace', new Set<String>{ 'Name', 'Tier__c' }));
    }

    @IsTest
    static void quoteMid() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_QuoteMid', new Set<String>{ 'Name', 'Tier__c' }));
    }

    @IsTest
    static void quoteBreak() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_QuoteBreak', new Set<String>{ 'Name', 'Tier__c' }));
    }

    @IsTest
    static void quoteTail() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_QuoteTail', new Set<String>{ 'Name', 'Tier__c' }));
    }

    @IsTest
    static void accents() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Accents', new Set<String>{ 'Name', 'Tier__c' }));
    }

    @IsTest
    static void json() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Json', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void octet() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Octet', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void excel() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Excel', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void text() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Text', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void storedRows() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Types');
        System.assertEquals('x', shown([SELECT Name, Active__c, Score__c, Opened__c, Tier__c, State__c, Level__c FROM Sb_Parent__c ORDER BY Name], null));
    }

    @IsTest
    static void otherCaseName() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'sb_csv_DEFAULTS', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void missingResource() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Missing', null));
    }

    @IsTest
    static void nullResource() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, null, null));
    }

    @IsTest
    static void emptyResource() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, '', null));
    }

    @IsTest
    static void nullType() {
        System.assertEquals('x', load(null, 'Sb_Csv_Defaults', null));
    }

    @IsTest
    static void nullBoth() {
        System.assertEquals('x', load(null, null, null));
    }

    @IsTest
    static void listType() {
        Object rows = Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Defaults');
        System.assertEquals('x', (rows instanceof List<Sb_Parent__c>) + ' ' + (rows instanceof List<Account>) + ' ' + ((List<SObject>) rows).getSObjectType());
    }

    @IsTest
    static void limitsUsed() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Many');
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Defaults');
        System.assertEquals('x', Limits.getDmlStatements() + ' ' + Limits.getDmlRows() + ' ' + Limits.getQueries() + ' ' + Limits.getQueryRows() + ' ' + [SELECT COUNT() FROM Sb_Parent__c]);
    }

    @IsTest
    static void limitedUser() {
        Profile p = [SELECT Id FROM Profile WHERE Name = 'Minimum Access - Salesforce'];
        User u = new User(LastName = 'Loader', Alias = 'sbload', Email = 'sbload@example.com', Username = 'sbload.fa@example.com.sbx', ProfileId = p.Id, TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'da_DK', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
        System.runAs(u) {
            System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Types', new Set<String>{ 'Name', 'Score__c', 'Opened__c' }));
        }
    }
}
