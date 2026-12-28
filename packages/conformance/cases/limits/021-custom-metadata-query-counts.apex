// getQueries and getQueryRows around queries of custom metadata types: with and without a long text field, relationships, flows, locators and cursors.
Integer q = Limits.getQueries();
Integer r = Limits.getQueryRows();
List<SObject> rows = [SELECT Id, DeveloperName FROM Sb_NpspItem__mdt];
System.debug('static: rows=' + rows.size() + ' queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
rows = Database.query('SELECT Id FROM Sb_NpspItem__mdt');
System.debug('dynamic: rows=' + rows.size() + ' queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
rows = Database.queryWithBinds('SELECT Id FROM Sb_NpspItem__mdt WHERE DeveloperName = :name', new Map<String, Object>{ 'name' => 'Sb_Ant' }, AccessLevel.USER_MODE);
System.debug('binds: rows=' + rows.size() + ' queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
Integer n = [SELECT COUNT() FROM Sb_NpspItem__mdt];
System.debug('count(): n=' + n + ' queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
n = Database.countQuery('SELECT COUNT() FROM Sb_NpspItem__mdt');
System.debug('countQuery: n=' + n + ' queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
for (Sb_NpspItem__mdt item : [SELECT Id FROM Sb_NpspItem__mdt]) {}
System.debug('for loop: queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
rows = [SELECT Id, Group__c, Group__r.DeveloperName FROM Sb_NpspItem__mdt WHERE Group__r.DeveloperName != null];
System.debug('parent: rows=' + rows.size() + ' queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
rows = [SELECT Id, (SELECT Id FROM Sb_NpspItems__r) FROM Sb_NpspGroup__mdt];
System.debug('children: rows=' + rows.size() + ' queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
rows = [SELECT Id FROM Sb_NpspItem__mdt WHERE Group__c IN (SELECT Id FROM Sb_NpspGroup__mdt)];
System.debug('semi-join: rows=' + rows.size() + ' queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
Sb_NpspItem__mdt.getAll();
Sb_NpspItem__mdt.getInstance('Sb_Ant');
Sb_Prose__mdt.getAll();
System.debug('getAll and getInstance: queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
q = Limits.getQueries();
r = Limits.getQueryRows();
rows = [SELECT Id, Short__c FROM Sb_Prose__mdt];
System.debug('long text type, short field: rows=' + rows.size() + ' queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
q = Limits.getQueries();
r = Limits.getQueryRows();
rows = [SELECT Id, Area__c FROM Sb_Prose__mdt];
System.debug('text area selected: queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
rows = [SELECT Id, Body__c FROM Sb_Prose__mdt];
System.debug('long text selected: rows=' + rows.size() + ' queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
q = Limits.getQueries();
r = Limits.getQueryRows();
rows = Database.query('SELECT Body__c FROM Sb_Prose__mdt');
System.debug('long text dynamic: rows=' + rows.size() + ' queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
q = Limits.getQueries();
r = Limits.getQueryRows();
n = [SELECT COUNT() FROM Sb_Prose__mdt];
System.debug('long text type count(): n=' + n + ' queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
q = Limits.getQueries();
r = Limits.getQueryRows();
rows = [SELECT Id, Prose__r.Short__c FROM Sb_ProseRef__mdt];
System.debug('parent short field: rows=' + rows.size() + ' queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
rows = [SELECT Id, Prose__r.Body__c FROM Sb_ProseRef__mdt];
System.debug('parent long text: rows=' + rows.size() + ' queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
q = Limits.getQueries();
r = Limits.getQueryRows();
rows = [SELECT Id, (SELECT Id FROM Refs__r) FROM Sb_Prose__mdt];
System.debug('children of long text type: rows=' + rows.size() + ' queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
q = Limits.getQueries();
r = Limits.getQueryRows();
rows = [SELECT Id, (SELECT Body__c FROM Bodies__r) FROM Sb_ProseHead__mdt];
System.debug('child long text: queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
q = Limits.getQueries();
r = Limits.getQueryRows();
rows = [SELECT Id, Head__r.DeveloperName FROM Sb_Prose__mdt];
System.debug('parent of long text type, no long field: queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
q = Limits.getQueries();
r = Limits.getQueryRows();
for (Sb_Prose__mdt p : [SELECT Body__c FROM Sb_Prose__mdt]) {}
System.debug('long text for loop: queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
q = Limits.getQueries();
r = Limits.getQueryRows();
rows = [SELECT Id FROM Sb_ProseRef__mdt WHERE Prose__c IN (SELECT Id FROM Sb_Prose__mdt)];
System.debug('semi-join over long text type: queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
q = Limits.getQueries();
r = Limits.getQueryRows();
new Flow.Interview.Sb_Mdt_Get(new Map<String, Object>()).start();
System.debug('flow get records: queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
q = Limits.getQueries();
r = Limits.getQueryRows();
new Flow.Interview.Sb_Mdt_Get_Long(new Map<String, Object>()).start();
System.debug('flow get records long text: queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
q = Limits.getQueries();
r = Limits.getQueryRows();
try {
    Database.getQueryLocator('SELECT Id FROM Sb_NpspItem__mdt');
    System.debug('query locator: queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r) + ' locatorRows=' + Limits.getQueryLocatorRows());
} catch (Exception e) {
    System.debug('query locator: ' + e.getTypeName() + ': ' + e.getMessage());
}
q = Limits.getQueries();
r = Limits.getQueryRows();
try {
    Database.getQueryLocator('SELECT Body__c FROM Sb_Prose__mdt');
    System.debug('query locator long text: queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r) + ' locatorRows=' + Limits.getQueryLocatorRows());
} catch (Exception e) {
    System.debug('query locator long text: ' + e.getTypeName() + ': ' + e.getMessage());
}
q = Limits.getQueries();
r = Limits.getQueryRows();
try {
    Database.Cursor c = Database.getCursor('SELECT Id FROM Sb_NpspItem__mdt');
    System.debug('cursor: queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
    c.fetch(0, 2);
    System.debug('cursor fetched: queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
} catch (Exception e) {
    System.debug('cursor: ' + e.getTypeName() + ': ' + e.getMessage());
}
q = Limits.getQueries();
r = Limits.getQueryRows();
try {
    Database.Cursor c = Database.getCursor('SELECT Body__c FROM Sb_Prose__mdt');
    System.debug('cursor long text: queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
    c.fetch(0, 2);
    System.debug('cursor long text fetched: queries=' + (Limits.getQueries() - q) + ' queryRows=' + (Limits.getQueryRows() - r));
} catch (Exception e) {
    System.debug('cursor long text: ' + e.getTypeName() + ': ' + e.getMessage());
}
q = Limits.getQueries();
rows = [SELECT Body__c FROM Sb_Prose__mdt WHERE DeveloperName = 'Sb_None'];
System.debug('long text, no rows: rows=' + rows.size() + ' queries=' + (Limits.getQueries() - q));
try {
    Database.getPaginationCursor('SELECT Id FROM Sb_NpspItem__mdt');
    System.debug('pagination cursor made');
} catch (Exception e) {
    System.debug('pagination cursor: ' + e.getTypeName() + ': ' + e.getMessage());
}
