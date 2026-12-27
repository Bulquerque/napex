// Which aggregate functions a picklist and a multi-select picklist refuse, and what the others give of a multi-select one.
insert new List<Sb_Nest__c>{
    new Sb_Nest__c(Name = 'mxm', Multi__c = 'Red'),
    new Sb_Nest__c(Name = 'mxm', Multi__c = 'Blue'),
    new Sb_Nest__c(Name = 'mxm', Multi__c = 'Red;Blue'),
    new Sb_Nest__c(Name = 'mxm')
};
List<String> aggregates = new List<String>{
    'SUM(Shade__c)', 'AVG(Shade__c)', 'COUNT(Shade__c)', 'COUNT_DISTINCT(Shade__c)',
    'SUM(Multi__c)', 'AVG(Multi__c)', 'MIN(Multi__c)', 'MAX(Multi__c)', 'COUNT(Multi__c)', 'COUNT_DISTINCT(Multi__c)'
};
for (String aggregate : aggregates) {
    try {
        AggregateResult r = Database.query('SELECT ' + aggregate + ' v FROM Sb_Nest__c WHERE Name = \'mxm\'');
        System.debug(aggregate + ' : ' + r.get('v'));
    } catch (Exception e) {
        System.debug(aggregate + ' : ' + e.getTypeName() + ' ' + e.getMessage());
    }
}
