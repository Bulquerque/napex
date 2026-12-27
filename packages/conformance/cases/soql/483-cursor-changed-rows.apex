// A cursor over rows changed, no longer matching the WHERE, added, undeleted, rolled back or changed by the caller after the cursor was made.
List<String> out = new List<String>();
String show(List<SObject> rows) {
    List<String> found = new List<String>();
    for (SObject row : rows) found.add(row.get('Name') + '/' + row.get('Site'));
    return String.join(found, ', ');
}
void both(String at, Database.PaginationCursor pc, Database.Cursor cur, Integer size) {
    Database.CursorFetchResult result = pc.fetchPage(0, size);
    out.add(at + ' page: ' + show(result.getRecords()) + ' next ' + result.getNextIndex() + ' deleted ' + result.getNumDeletedRecords() + ' records ' + pc.getNumRecords());
    try {
        out.add(at + ' fetch: ' + show(cur.fetch(0, size)) + ' records ' + cur.getNumRecords());
    } catch (Exception e) {
        out.add(at + ' fetch: ' + e.getTypeName() + ' ' + e.getMessage());
    }
}
List<Account> made = new List<Account>();
for (Integer i = 0; i < 4; i++) made.add(new Account(Name = 'Sbchg-' + i, Site = 'in'));
insert made;
String query = 'SELECT Id, Name, Site FROM Account WHERE Name LIKE \'Sbchg-%\' AND Site = \'in\' ORDER BY Name';
Database.PaginationCursor pc = Database.getPaginationCursor(query);
Database.Cursor cur = Database.getCursor(query);
made[0].Name = 'Sbchg-9';
made[1].Site = 'out';
update new List<Account>{ made[0], made[1] };
insert new Account(Name = 'Sbchg-00', Site = 'in');
both('changed', pc, cur, 4);
delete made[2];
both('deleted', pc, cur, 3);
undelete made[2];
both('undeleted', pc, cur, 4);
Savepoint sp = Database.setSavepoint();
delete made[3];
made[2].Site = 'later';
update made[2];
both('before rollback', pc, cur, 3);
Database.rollback(sp);
both('rolled back', pc, cur, 4);
List<SObject> first = pc.fetchPage(0, 2).getRecords();
first[0].put('Site', 'mine');
out.add('after the caller wrote: ' + show(pc.fetchPage(0, 2).getRecords()));
List<SObject> fetched = cur.fetch(0, 2);
fetched[0].put('Site', 'mine');
out.add('after the caller wrote: ' + show(cur.fetch(0, 2)));
Database.CursorFetchResult kept = pc.fetchPage(0, 2);
delete made[0];
out.add('a result kept over a delete: ' + show(kept.getRecords()) + ' deleted ' + kept.getNumDeletedRecords());
kept.getRecords()[1].put('Site', 'mine');
out.add('getRecords again: ' + show(kept.getRecords()));
Contact person = new Contact(LastName = 'Sbchg-person', AccountId = made[3].Id);
insert person;
Database.PaginationCursor parent = Database.getPaginationCursor('SELECT LastName, Account.Name FROM Contact WHERE LastName = \'Sbchg-person\'');
made[3].Name = 'Sbchg-renamed';
update made[3];
for (SObject row : parent.fetchPage(0, 1).getRecords()) out.add('parent field: ' + ((Contact) row).Account.Name);
List<Account> gone = new List<Account>{ new Account(Name = 'Sbbin-0'), new Account(Name = 'Sbbin-1'), new Account(Name = 'Sbbin-2') };
insert gone;
delete gone[0];
try {
    String all = 'SELECT Id, Name, Site FROM Account WHERE Name LIKE \'Sbbin-%\' ORDER BY Name ALL ROWS';
    Database.PaginationCursor binned = Database.getPaginationCursor(all);
    Database.Cursor binnedCur = Database.getCursor(all);
    both('all rows', binned, binnedCur, 3);
    delete gone[1];
    both('all rows, then deleted', binned, binnedCur, 2);
} catch (Exception e) {
    out.add('all rows: ' + e.getTypeName() + ' ' + e.getMessage());
}
for (String s : out) System.debug(s);
