// Queries of a custom metadata type past 100, and after 100 queries of another object.
for (Integer i = 0; i < 101; i++) {
    List<Sb_NpspItem__mdt> items = [SELECT Id FROM Sb_NpspItem__mdt];
}
System.debug('101 queries: queries=' + Limits.getQueries() + ' queryRows=' + Limits.getQueryRows());
for (Integer i = 0; i < 100; i++) {
    List<Account> accounts = [SELECT Id FROM Account LIMIT 1];
}
System.debug('plus 100 on Account: queries=' + Limits.getQueries());
List<Sb_NpspItem__mdt> more = Database.query('SELECT Id FROM Sb_NpspItem__mdt');
System.debug('one more on custom metadata: rows=' + more.size() + ' queries=' + Limits.getQueries());
