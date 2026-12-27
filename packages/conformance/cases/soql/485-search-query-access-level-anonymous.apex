// Search.query with an AccessLevel in anonymous Apex: each level, a null level, and a level beside a WITH clause in the text.
insert new Account(Name = 'Sq485 Co');
String find = 'FIND \'Sq485\' IN ALL FIELDS RETURNING Account(Name)';
List<String> texts = new List<String>{ find, find + ' WITH USER_MODE', find + ' WITH SYSTEM_MODE', find + ' WITH SECURITY_ENFORCED' };
List<AccessLevel> levels = new List<AccessLevel>{ AccessLevel.USER_MODE, AccessLevel.SYSTEM_MODE, null };
List<String> labels = new List<String>{ 'user', 'system', 'null' };
for (Integer i = 0; i < levels.size(); i++) {
    AccessLevel level = levels[i];
    for (String q : texts) {
        String shown = labels[i] + ' [' + q.substringAfter('Account(Name)') + '] ';
        try {
            List<List<SObject>> r = Search.query(q, level);
            System.debug(shown + 'ok ' + r.size() + ' ' + r[0].size());
        } catch (Exception e) {
            System.debug(shown + e.getTypeName() + ': ' + e.getMessage());
        }
    }
}
try {
    List<List<SObject>> r = Search.query(find + ' WITH SECURITY_ENFORCED');
    System.debug('no level enforced ok ' + r.size() + ' ' + r[0].size());
} catch (Exception e) {
    System.debug('no level enforced ' + e.getTypeName() + ': ' + e.getMessage());
}
System.debug(Limits.getSoslQueries() + ' ' + Limits.getQueries() + ' ' + Limits.getQueryRows());
