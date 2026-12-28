// Custom metadata takes no aggregate function: the run-time refusal and what it counts.
String[] queries = new List<String>{
    'SELECT Note__c n, COUNT(Id) c FROM Sb_Setting__mdt GROUP BY Note__c',
    'SELECT Note__c n, COUNT(DeveloperName) c FROM Sb_Setting__mdt GROUP BY Note__c',
    'SELECT Note__c n, MAX(Count__c) m FROM Sb_Setting__mdt GROUP BY Note__c',
    'SELECT COUNT(Id) c FROM Sb_Setting__mdt',
    'SELECT COUNT(DeveloperName) c FROM Sb_Setting__mdt',
    'SELECT COUNT(Note__c) c FROM Sb_Setting__mdt',
    'SELECT COUNT(Count__c) c FROM Sb_Setting__mdt',
    'SELECT MAX(Count__c) m FROM Sb_Setting__mdt',
    'SELECT MIN(Note__c) m FROM Sb_Setting__mdt',
    'SELECT MAX(DeveloperName) m FROM Sb_Setting__mdt',
    'SELECT SUM(Count__c) s FROM Sb_Setting__mdt',
    'SELECT AVG(Count__c) a FROM Sb_Setting__mdt',
    'SELECT COUNT_DISTINCT(Note__c) c FROM Sb_Setting__mdt',
    'SELECT COUNT_DISTINCT(DeveloperName) c FROM Sb_Setting__mdt',
    'SELECT Note__c n FROM Sb_Setting__mdt GROUP BY Note__c HAVING COUNT(Note__c) > 0',
    'SELECT COUNT(Group__r.DeveloperName) c FROM Sb_NpspItem__mdt',
    'SELECT COUNT(MasterLabel) c FROM Sb_Setting__mdt'
};
for (String text : queries) {
    System.debug(text);
    Integer q = Limits.getQueries();
    Integer r = Limits.getQueryRows();
    Integer a = Limits.getAggregateQueries();
    try {
        List<SObject> rows = Database.query(text);
        System.debug('rows=' + rows.size() + ' first=' + (rows.isEmpty() ? '' : String.valueOf(rows[0])));
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
    System.debug('queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r) + ' aggregate=' + (Limits.getAggregateQueries() - a));
}
