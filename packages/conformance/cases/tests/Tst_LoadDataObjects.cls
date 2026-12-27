@IsTest
private class Tst_LoadDataObjects {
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
    static void settings() {
        System.assertEquals('x', load(Sb_List__c.SObjectType, 'Sb_Csv_Settings', null));
    }

    @IsTest
    static void meta() {
        System.assertEquals('x', load(Sb_Setting__mdt.SObjectType, 'Sb_Csv_Meta', null));
    }

    @IsTest
    static void label() {
        System.assertEquals('x', load(Sb_Setting__mdt.SObjectType, 'Sb_Csv_Label', null));
    }

    @IsTest
    static void noLabel() {
        System.assertEquals('x', load(Sb_Setting__mdt.SObjectType, 'Sb_Csv_NoLabel', null));
    }

    @IsTest
    static void metaBadName() {
        System.assertEquals('x', load(Sb_Setting__mdt.SObjectType, 'Sb_Csv_MetaBadName', null));
    }

    @IsTest
    static void metaLong() {
        System.assertEquals('x', load(Sb_Setting__mdt.SObjectType, 'Sb_Csv_MetaLong', null));
    }

    @IsTest
    static void metaQualified() {
        System.assertEquals('x', load(Sb_Setting__mdt.SObjectType, 'Sb_Csv_MetaQualified', null));
    }

    @IsTest
    static void metaEntity() {
        System.assertEquals('x', load(Sb_Entity__mdt.SObjectType, 'Sb_Csv_MetaEntity', null));
    }

    @IsTest
    static void metaItemsNamed() {
        System.assertEquals('x', load(Sb_NpspItem__mdt.SObjectType, 'Sb_Csv_MetaItemsNamed', null));
    }

    @IsTest
    static void metaRelated() {
        Test.loadData(Sb_NpspGroup__mdt.SObjectType, 'Sb_Csv_MetaGroups');
        String loaded = load(Sb_NpspItem__mdt.SObjectType, 'Sb_Csv_MetaItems', null);
        System.assertEquals('x', loaded + ' ' + [SELECT Group__r.DeveloperName FROM Sb_NpspItem__mdt WHERE DeveloperName = 'ItemOne'].Group__r?.DeveloperName);
    }

    @IsTest
    static void metaStored() {
        Test.loadData(Sb_Setting__mdt.SObjectType, 'Sb_Csv_Meta');
        System.assertEquals('x', shown([SELECT DeveloperName, Label, MasterLabel, QualifiedApiName, NamespacePrefix, Note__c, Count__c, Flag__c, Ratio__c FROM Sb_Setting__mdt ORDER BY DeveloperName], null));
    }

    @IsTest
    static void metaGetAll() {
        Test.loadData(Sb_Setting__mdt.SObjectType, 'Sb_Csv_Meta');
        List<String> names = new List<String>(Sb_Setting__mdt.getAll().keySet());
        names.sort();
        System.assertEquals('x', names + ' ' + Sb_Setting__mdt.getInstance('Loaded')?.Note__c + ' ' + Sb_Setting__mdt.getInstance('Loaded')?.Ratio__c + ' ' + Sb_Setting__mdt.getInstance('Beta').Ratio__c);
    }

    @IsTest
    static void metaLimits() {
        Test.loadData(Sb_Setting__mdt.SObjectType, 'Sb_Csv_Meta');
        System.assertEquals('x', Limits.getDmlStatements() + ' ' + Limits.getDmlRows() + ' ' + Limits.getQueries());
    }

    @IsTest
    static void metaThenRecord() {
        Test.loadData(Sb_Setting__mdt.SObjectType, 'Sb_Csv_Meta');
        insert new User(LastName = 'Mixed', Alias = 'sbmix', Email = 'sbmix@example.com', Username = 'sbmix.fa@example.com.sbx', ProfileId = UserInfo.getProfileId(), TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'da_DK', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
        insert new Account(Name = 'x');
    }

    @IsTest
    static void metaAfterRecord() {
        insert new Account(Name = 'x');
        System.assertEquals('x', load(Sb_Setting__mdt.SObjectType, 'Sb_Csv_Meta', new Set<String>{ 'DeveloperName' }));
    }

    @IsTest
    static void settingRead() {
        Test.loadData(Sb_List__c.SObjectType, 'Sb_Csv_Settings');
        System.assertEquals('x', Sb_List__c.getValues('keyed')?.Note__c + ' ' + [SELECT COUNT() FROM Sb_List__c]);
    }
}
