// The 101st query of a custom metadata type that selects a long text field.
for (Integer i = 0; i < 100; i++) {
    List<Sb_Prose__mdt> items = [SELECT Body__c FROM Sb_Prose__mdt];
}
System.debug('100 long text queries: queries=' + Limits.getQueries());
List<Sb_Prose__mdt> items = [SELECT Body__c FROM Sb_Prose__mdt];
System.debug('101st returned: queries=' + Limits.getQueries());
