@IsTest
private class Tst_LoadDataValues {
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
    static void noField() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_NoField', new Set<String>{ 'Name', 'Tier__c', 'Shape__c', 'Score__c' }));
    }

    @IsTest
    static void formula() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Formula', new Set<String>{ 'Name', 'Tier__c', 'Shape__c', 'Score__c' }));
    }

    @IsTest
    static void formulaBlank() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_FormulaBlank', new Set<String>{ 'Name', 'Tier__c', 'Shape__c', 'Score__c' }));
    }

    @IsTest
    static void tooLong() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_TooLong', new Set<String>{ 'Name', 'Tier__c', 'Shape__c', 'Score__c' }));
    }

    @IsTest
    static void rule() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Rule', new Set<String>{ 'Name', 'Tier__c', 'Shape__c', 'Score__c' }));
    }

    @IsTest
    static void noName() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_NoName', new Set<String>{ 'Name', 'Tier__c', 'Shape__c', 'Score__c' }));
    }

    @IsTest
    static void audit() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Audit', new Set<String>{ 'Name', 'CreatedDate', 'LastModifiedDate', 'SystemModstamp', 'IsDeleted' }));
    }

    @IsTest
    static void stamp() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Stamp', new Set<String>{ 'Name', 'CreatedDate', 'LastModifiedDate', 'SystemModstamp', 'IsDeleted' }));
    }

    @IsTest
    static void badNumber() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_BadNumber', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void thousands() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Thousands', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void numbers() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Numbers', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void numInf() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_NumInf', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void numNan() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_NumNan', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void numSuffix() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_NumSuffix', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void numBig() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_NumBig', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void numLong() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_NumLong', new Set<String>{ 'Name', 'Score__c' }));
    }

    @IsTest
    static void badBool() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_BadBool', new Set<String>{ 'Name', 'Active__c' }));
    }

    @IsTest
    static void bools() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Bools', new Set<String>{ 'Name', 'Active__c' }));
    }

    @IsTest
    static void badDate() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_BadDate', new Set<String>{ 'Name', 'Opened__c' }));
    }

    @IsTest
    static void usDate() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_UsDate', new Set<String>{ 'Name', 'Opened__c' }));
    }

    @IsTest
    static void dateShort() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_DateShort', new Set<String>{ 'Name', 'Opened__c' }));
    }

    @IsTest
    static void dateOver() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_DateOver', new Set<String>{ 'Name', 'Opened__c' }));
    }

    @IsTest
    static void dates() {
        System.assertEquals('x', load(Sb_Parent__c.SObjectType, 'Sb_Csv_Dates', new Set<String>{ 'Name', 'Opened__c' }));
    }

    @IsTest
    static void intBad() {
        System.assertEquals('x', load(Account.SObjectType, 'Sb_Csv_IntBad', new Set<String>{ 'Name', 'NumberOfEmployees' }));
    }

    @IsTest
    static void intPart() {
        System.assertEquals('x', load(Account.SObjectType, 'Sb_Csv_IntPart', new Set<String>{ 'Name', 'NumberOfEmployees' }));
    }

    @IsTest
    static void intBig() {
        System.assertEquals('x', load(Account.SObjectType, 'Sb_Csv_IntBig', new Set<String>{ 'Name', 'NumberOfEmployees' }));
    }

    @IsTest
    static void ints() {
        System.assertEquals('x', load(Account.SObjectType, 'Sb_Csv_Ints', new Set<String>{ 'Name', 'NumberOfEmployees' }));
    }

    @IsTest
    static void noAccName() {
        System.assertEquals('x', load(Account.SObjectType, 'Sb_Csv_NoAccName', new Set<String>{ 'Name', 'NumberOfEmployees' }));
    }

    @IsTest
    static void email() {
        System.assertEquals('x', load(Contact.SObjectType, 'Sb_Csv_Email', new Set<String>{ 'LastName', 'Email' }));
    }

    @IsTest
    static void ruleReq() {
        System.assertEquals('x', load(Sb_Rule__c.SObjectType, 'Sb_Csv_RuleReq', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void rulePick() {
        System.assertEquals('x', load(Sb_Rule__c.SObjectType, 'Sb_Csv_RulePick', new Set<String>{ 'Name' }));
    }

    @IsTest
    static void ats() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents');
        System.assertEquals('x', load(Sb_Child__c.SObjectType, 'Sb_Csv_Ats', new Set<String>{ 'Kind__c', 'At__c' }));
    }

    @IsTest
    static void atNoColon() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents');
        System.assertEquals('x', load(Sb_Child__c.SObjectType, 'Sb_Csv_AtNoColon', new Set<String>{ 'Kind__c', 'At__c' }));
    }

    @IsTest
    static void atDate() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents');
        System.assertEquals('x', load(Sb_Child__c.SObjectType, 'Sb_Csv_AtDate', new Set<String>{ 'Kind__c', 'At__c' }));
    }

    @IsTest
    static void atSpace() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents');
        System.assertEquals('x', load(Sb_Child__c.SObjectType, 'Sb_Csv_AtSpace', new Set<String>{ 'Kind__c', 'At__c' }));
    }

    @IsTest
    static void badAt() {
        Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Parents');
        System.assertEquals('x', load(Sb_Child__c.SObjectType, 'Sb_Csv_BadAt', new Set<String>{ 'Kind__c', 'At__c' }));
    }

    @IsTest
    static void nothingKept() {
        load(Sb_Parent__c.SObjectType, 'Sb_Csv_Rule', null);
        System.assertEquals('x', [SELECT COUNT() FROM Sb_Parent__c] + ' ' + Limits.getDmlStatements() + ' ' + Limits.getDmlRows());
    }
}
