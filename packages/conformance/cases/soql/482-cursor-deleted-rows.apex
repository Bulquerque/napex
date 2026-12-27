// A pagination cursor and a standard cursor over rows deleted after the cursor was made: the page, the next index, the deleted count, the number of records and what a fetch counts. A page of size 0 is left out: fetchPage(0, 0) ends the script with System.UnexpectedException, a Salesforce system error.
String names(List<SObject> rows) {
    List<String> found = new List<String>();
    for (SObject row : rows) found.add(((String) row.get('Name')).substringAfter('-'));
    return String.join(found, ',');
}
void page(Database.PaginationCursor pc, Integer start, Integer size) {
    Integer queries = Limits.getQueries();
    Integer rows = Limits.getQueryRows();
    String at = 'page ' + start + ',' + size + ': ';
    try {
        Database.CursorFetchResult result = pc.fetchPage(start, size);
        System.debug(at + '[' + names(result.getRecords()) + '] next ' + result.getNextIndex() + ' deleted ' + result.getNumDeletedRecords() + ' | queries ' + (Limits.getQueries() - queries) + ' rows ' + (Limits.getQueryRows() - rows));
    } catch (Exception e) {
        System.debug(at + e.getTypeName() + ' ' + e.getMessage());
    }
}
void fetch(Database.Cursor cur, Integer start, Integer size) {
    Integer queries = Limits.getQueries();
    Integer rows = Limits.getQueryRows();
    String at = 'fetch ' + start + ',' + size + ': ';
    try {
        List<SObject> found = cur.fetch(start, size);
        System.debug(at + '[' + names(found) + '] | queries ' + (Limits.getQueries() - queries) + ' rows ' + (Limits.getQueryRows() - rows));
    } catch (Exception e) {
        System.debug(at + e.getTypeName() + ' ' + e.getMessage());
    }
}
List<Account> made = new List<Account>();
for (Integer i = 0; i < 7; i++) made.add(new Account(Name = 'Sbdel-' + i));
insert made;
String query = 'SELECT Id, Name FROM Account WHERE Name LIKE \'Sbdel-%\' ORDER BY Name';
Database.PaginationCursor pc = Database.getPaginationCursor(query);
Database.Cursor cur = Database.getCursor(query);
System.debug('nothing deleted');
page(pc, 0, 3);
page(pc, 4, 3);
delete made[1];
System.debug('deleted 1, records ' + pc.getNumRecords() + ' ' + cur.getNumRecords());
page(pc, 0, 3);
page(pc, 0, 1);
page(pc, 1, 1);
page(pc, 2, 2);
page(pc, 4, 3);
page(pc, 0, 7);
fetch(cur, 0, 3);
fetch(cur, 1, 1);
fetch(cur, 4, 3);
delete made[2];
System.debug('deleted 1,2');
page(pc, 0, 2);
page(pc, 1, 2);
page(pc, 1, 1);
page(pc, 2, 1);
delete new List<Account>{ made[5], made[6] };
System.debug('deleted 1,2,5,6, records ' + pc.getNumRecords() + ' ' + cur.getNumRecords());
page(pc, 3, 2);
page(pc, 3, 4);
page(pc, 4, 2);
page(pc, 5, 1);
page(pc, 5, 2);
page(pc, 6, 1);
page(pc, 6, 2);
page(pc, 7, 1);
page(pc, 0, 7);
page(pc, 0, 8);
fetch(cur, 5, 2);
fetch(cur, 5, 3);
fetch(cur, 7, 0);
delete new List<Account>{ made[0], made[3], made[4] };
System.debug('all deleted, records ' + pc.getNumRecords() + ' ' + cur.getNumRecords());
page(pc, 0, 2);
page(pc, 0, 7);
page(pc, 6, 1);
fetch(cur, 0, 7);
Database.emptyRecycleBin(new List<Account>{ made[0], made[1] });
System.debug('emptied 0,1');
page(pc, 0, 2);
fetch(cur, 0, 2);
