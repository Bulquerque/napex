@IsTest
private class Tst_LoadDataRows {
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
    static void contacts() {
        System.assertEquals('x', load(Contact.SObjectType, 'Sb_Csv_Contacts', null));
    }

    @IsTest
    static void opps() {
        System.assertEquals('x', load(Opportunity.SObjectType, 'Sb_Csv_Opps', null));
    }

    @IsTest
    static void products() {
        System.assertEquals('x', load(Product2.SObjectType, 'Sb_Csv_Products', null));
    }

    @IsTest
    static void metaBare() {
        System.assertEquals('x', load(Sb_Setting__mdt.SObjectType, 'Sb_Csv_MetaBare', null));
    }

    @IsTest
    static void labelStored() {
        Test.loadData(Sb_Setting__mdt.SObjectType, 'Sb_Csv_Label');
        System.assertEquals('x', shown([SELECT DeveloperName, Label, MasterLabel, QualifiedApiName FROM Sb_Setting__mdt WHERE DeveloperName = 'Loaded'], null));
    }

    @IsTest
    static void qualifiedStored() {
        Test.loadData(Sb_Setting__mdt.SObjectType, 'Sb_Csv_MetaQualified');
        System.assertEquals('x', shown([SELECT DeveloperName, Label, MasterLabel, QualifiedApiName FROM Sb_Setting__mdt WHERE DeveloperName = 'Loaded'], null));
    }

    @IsTest
    static void fill() {
        System.assertEquals('x', load(Sb_NpspFill__mdt.SObjectType, 'Sb_Csv_Fill', null));
    }

    @IsTest
    static void fillBlank() {
        System.assertEquals('x', load(Sb_NpspFill__mdt.SObjectType, 'Sb_Csv_FillBlank', null));
    }

    @IsTest
    static void percent() {
        System.assertEquals('x', load(Sb_Hist__c.SObjectType, 'Sb_Csv_Percent', new Set<String>{ 'Name', 'Rate__c' }));
    }

    @IsTest
    static void finer() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Finer', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void oppsFiner() {
        System.assertEquals('x', load(Opportunity.SObjectType, 'Sb_Csv_OppsFiner', new Set<String>{ 'Name', 'Amount' }));
    }

    @IsTest
    static void finerStored() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Finer');
        Test.loadData(Opportunity.SObjectType, 'Sb_Csv_OppsFiner');
        List<String> held = new List<String>();
        for (Sb_Parent__c row : [SELECT Score__c FROM Sb_Parent__c ORDER BY Name]) held.add('' + row.Score__c);
        for (Opportunity row : [SELECT Amount FROM Opportunity ORDER BY Name]) held.add('' + row.Amount);
        System.assertEquals('x', String.join(held, ' '));
    }

    @IsTest
    static void quoteBlank() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_QuoteBlank', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void fieldOnly() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_FieldOnly', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void longBad() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_LongBad', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void idMissing() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_IdMissing', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void padded() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Padded', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void headerOtherCase() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'sb_csv_HEADER', null));
    }

    @IsTest
    static void longOtherCase() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'sb_csv_LONG', null));
    }

    @IsTest
    static void formulaOtherCase() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'sb_csv_FORMULA', null));
    }

    @IsTest
    static void unsetField() {
        Sb_Parent__c row = (Sb_Parent__c) Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Defaults')[0];
        System.assertEquals('x', row.Ext__c + ' ' + row.Score__c + ' ' + row.isSet('Ext__c') + ' ' + row.Children__c);
    }

    @IsTest
    static void settingByDml() {
        insert new Sb_List__c(Name = 'plain');
        System.assertEquals('x', '' + [SELECT SetupOwnerId FROM Sb_List__c].SetupOwnerId?.getSObjectType());
    }

    @IsTest
    static void cleanStatusByDml() {
        insert new Account(Name = 'plain');
        System.assertEquals('x', '' + [SELECT CleanStatus FROM Account].CleanStatus);
    }

    @IsTest
    static void contactCleanStatusByDml() {
        insert new Contact(LastName = 'plain');
        System.assertEquals('x', '' + [SELECT CleanStatus FROM Contact].CleanStatus);
    }

    @IsTest
    static void leadCleanStatusByDml() {
        insert new Lead(LastName = 'plain', Company = 'plain');
        System.assertEquals('x', '' + [SELECT CleanStatus FROM Lead].CleanStatus);
    }

    @IsTest
    static void recordTypeByDml() {
        insert new Sb_Parent__c(Name = 'plain');
        System.assertEquals('x', '' + [SELECT RecordType.DeveloperName FROM Sb_Parent__c].RecordType?.DeveloperName);
    }

    @IsTest
    static void updateLoaded() {
        List<Sb_Parent__c> rows = Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Defaults');
        rows[0].Tier__c = 'silver';
        update rows;
        System.assertEquals('x', [SELECT Tier__c FROM Sb_Parent__c].Tier__c);
    }

    @IsTest
    static void addToLoaded() {
        List<SObject> rows = Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Defaults');
        rows.add(new Account(Name = 'other'));
        System.assertEquals('x', rows.size() + ' ' + (rows[0].getSObjectType() == Sb_Parent__c.SObjectType));
    }
}
