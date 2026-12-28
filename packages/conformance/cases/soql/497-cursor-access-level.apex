// Database.getCursor and getPaginationCursor with an AccessLevel: USER_MODE, SYSTEM_MODE in anonymous Apex, a null level, a null query and a bind from a local variable.
insert new List<Account>{ new Account(Name = 'lvl1'), new Account(Name = 'lvl2') };
String q = 'SELECT Name FROM Account WHERE Name LIKE \'lvl%\' ORDER BY Name';
String prefix = 'lvl%';
String bound = 'SELECT Name FROM Account WHERE Name LIKE :prefix';
String noQuery;
AccessLevel noLevel;
void cursor(String label, String text, AccessLevel level) {
    try {
        Database.Cursor cur = Database.getCursor(text, level);
        System.debug(label + ' records ' + cur.getNumRecords() + ' fetched ' + cur.fetch(0, cur.getNumRecords()).size());
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
void paged(String label, String text, AccessLevel level) {
    try {
        Database.PaginationCursor pc = Database.getPaginationCursor(text, level);
        System.debug(label + ' paged records ' + pc.getNumRecords() + ' fetched ' + pc.fetchPage(0, pc.getNumRecords()).getRecords().size());
    } catch (Exception e) {
        System.debug(label + ' paged ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
cursor('user', q, AccessLevel.USER_MODE);
paged('user', q, AccessLevel.USER_MODE);
cursor('system', q, AccessLevel.SYSTEM_MODE);
paged('system', q, AccessLevel.SYSTEM_MODE);
cursor('null level', q, noLevel);
paged('null level', q, noLevel);
cursor('null query', noQuery, AccessLevel.USER_MODE);
paged('null query', noQuery, AccessLevel.USER_MODE);
cursor('null both', noQuery, noLevel);
paged('null both', noQuery, noLevel);
cursor('null level bad query', 'nonsense', noLevel);
try {
    System.debug('local bind ' + Database.getCursor(bound, AccessLevel.USER_MODE).getNumRecords());
} catch (Exception e) {
    System.debug('local bind ' + e.getTypeName() + ': ' + e.getMessage());
}
try {
    System.debug('system binds ' + Database.getCursorWithBinds(q, new Map<String, Object>(), AccessLevel.SYSTEM_MODE).getNumRecords());
} catch (Exception e) {
    System.debug('system binds ' + e.getTypeName() + ': ' + e.getMessage());
}
try {
    System.debug('system binds paged ' + Database.getPaginationCursorWithBinds(q, new Map<String, Object>(), AccessLevel.SYSTEM_MODE).getNumRecords());
} catch (Exception e) {
    System.debug('system binds paged ' + e.getTypeName() + ': ' + e.getMessage());
}
System.debug(Limits.getQueries() + ' ' + Limits.getApexCursorRows() + ' ' + Limits.getFetchCallsOnApexCursor());
