// A query cannot group by an auto-number field: a custom one, a custom object's name and a standard one.
System.debug([SELECT COUNT(Id) n FROM Sb_Auto__c].size());
System.debug(Database.query('SELECT Plain__c, COUNT(Id) n FROM Sb_Auto__c GROUP BY Plain__c').size() >= 0);
// next transaction
System.debug(Database.query('SELECT Name, COUNT(Id) n FROM Sb_RollKid__c GROUP BY Name').size() >= 0);
// next transaction
System.debug(Database.query('SELECT CaseNumber, COUNT(Id) n FROM Case GROUP BY CaseNumber').size() >= 0);
