// Test.loadData outside a test.
try {
    System.debug(Test.loadData(Sb_Parent__c.SObjectType, 'Sb_Csv_Defaults').size());
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
