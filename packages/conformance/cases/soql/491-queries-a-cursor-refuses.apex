// The queries a cursor and a pagination cursor refuse: grouped, aggregated, counted and with a child subquery.
void show(String label, String q) {
    try {
        Database.Cursor cur = Database.getCursor(q);
        System.debug(label + ' records ' + cur.getNumRecords());
        for (SObject row : cur.fetch(0, cur.getNumRecords())) {
            System.debug(label + ' row ' + (row instanceof AggregateResult) + ' ' + row.getPopulatedFieldsAsMap().keySet());
        }
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName() + ' ' + e.getMessage());
    }
    try {
        Database.PaginationCursor pc = Database.getPaginationCursor(q);
        System.debug(label + ' paged records ' + pc.getNumRecords());
        for (SObject row : pc.fetchPage(0, pc.getNumRecords()).getRecords()) {
            System.debug(label + ' paged row ' + (row instanceof AggregateResult) + ' ' + row.getPopulatedFieldsAsMap().keySet());
        }
    } catch (Exception e) {
        System.debug(label + ' paged ' + e.getTypeName() + ' ' + e.getMessage());
    }
}
insert new List<Account>{ new Account(Name = 'Sbgrp-a'), new Account(Name = 'Sbgrp-b') };
String where_x = ' FROM Account WHERE Name LIKE \'Sbgrp-%\'';
show('by id', 'SELECT Id' + where_x + ' GROUP BY Id');
show('by name', 'SELECT Name' + where_x + ' GROUP BY Name');
show('counted', 'SELECT Id, COUNT(Name) n' + where_x + ' GROUP BY Id');
show('max', 'SELECT MAX(Name) m' + where_x);
show('count', 'SELECT COUNT()' + where_x);
show('children', 'SELECT Name, (SELECT LastName FROM Contacts)' + where_x);
show('children of none', 'SELECT Name, (SELECT LastName FROM Contacts) FROM Account WHERE Name = \'Sbgrp-none\'');
try {
    Database.getCursorWithBinds('SELECT Id' + where_x + ' GROUP BY Id', new Map<String, Object>(), AccessLevel.USER_MODE);
} catch (Exception e) {
    System.debug('with binds ' + e.getTypeName() + ' ' + e.getMessage());
}
System.debug(Limits.getApexCursorRows() + ' ' + Limits.getFetchCallsOnApexCursor() + ' ' + Limits.getQueries());
