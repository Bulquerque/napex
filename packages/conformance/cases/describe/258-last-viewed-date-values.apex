// The values of LastViewedDate and LastReferencedDate on a custom object with a tab, and SOQL over them
Sb_Tabbed__c r = new Sb_Tabbed__c(Name = 'Sb one');
System.debug(r.LastViewedDate);
insert r;
System.debug(r.LastViewedDate);
System.debug(r.LastReferencedDate);
System.debug(r.get('LastViewedDate'));
System.debug(r.getPopulatedFieldsAsMap().containsKey('LastViewedDate'));
Sb_Tabbed__c q = [SELECT LastViewedDate, LastReferencedDate FROM Sb_Tabbed__c WHERE Id = :r.Id];
System.debug(q.LastViewedDate);
System.debug(q.LastReferencedDate);
System.debug(q.getPopulatedFieldsAsMap().containsKey('LastViewedDate'));
System.debug(JSON.serialize(q.getPopulatedFieldsAsMap().keySet().contains('LastReferencedDate')));
System.debug([SELECT COUNT() FROM Sb_Tabbed__c WHERE LastViewedDate = null AND LastReferencedDate = null]);
System.debug([SELECT COUNT() FROM Sb_Tabbed__c WHERE LastViewedDate != null]);
System.debug([SELECT COUNT() FROM Sb_Tabbed__c WHERE LastReferencedDate = TODAY]);
System.debug([SELECT Name FROM Sb_Tabbed__c ORDER BY LastViewedDate DESC NULLS LAST, LastReferencedDate].size());
AggregateResult a = [SELECT MAX(LastViewedDate) v, MIN(LastReferencedDate) f FROM Sb_Tabbed__c];
System.debug(a.get('v'));
System.debug(a.get('f'));
r.Name = 'Sb two';
update r;
q = [SELECT LastViewedDate, LastReferencedDate FROM Sb_Tabbed__c WHERE Id = :r.Id];
System.debug(q.LastViewedDate);
System.debug(q.LastReferencedDate);
for (String query : new List<String>{ 'SELECT LastViewedDate FROM Sb_Untabbed__c', 'SELECT LastReferencedDate FROM Sb_Untabbed__c' }) {
    try {
        Database.query(query);
        System.debug('ran');
    } catch (QueryException e) {
        System.debug(e.getMessage());
    }
}
