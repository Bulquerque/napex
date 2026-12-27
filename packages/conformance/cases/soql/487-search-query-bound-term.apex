// Search.query with the FIND term as a bind variable: found, short, empty, null and written in other ways.
String term = 'Sq487';
for (String t : new List<String>{ 'Sq487', 'a', '', '  ', null, '()', 'clark OR', 'it\'s', 'a\\(b\\)' }) {
    term = t;
    try {
        List<List<SObject>> r = Search.query('FIND :term IN ALL FIELDS RETURNING Account(Name)', AccessLevel.USER_MODE);
        System.debug('[' + t + '] ok ' + r.size() + ' ' + r[0].size() + ' sosl ' + Limits.getSoslQueries());
    } catch (Exception e) {
        System.debug('[' + t + '] ' + e.getTypeName() + ': ' + e.getMessage() + ' sosl ' + Limits.getSoslQueries());
    }
}
term = 'Sq487';
for (String q : new List<String>{ 'FIND : term IN ALL FIELDS RETURNING Account(Name)', 'find :TERM IN ALL FIELDS RETURNING Account(Name)' }) {
    try {
        List<List<SObject>> r = Search.query(q);
        System.debug(q + ' ok ' + r.size() + ' ' + r[0].size());
    } catch (Exception e) {
        System.debug(q + ' ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
System.debug(Limits.getSoslQueries());
try {
    Search.query('FIND \'a\' IN ALL FIELDS RETURNING Account(Name)');
} catch (Exception e) {
    System.debug('literal ' + e.getTypeName() + ' sosl ' + Limits.getSoslQueries());
}
Integer twelve = 12;
try {
    Search.query('FIND :twelve IN ALL FIELDS RETURNING Account(Name)');
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage() + ' sosl ' + Limits.getSoslQueries());
}
