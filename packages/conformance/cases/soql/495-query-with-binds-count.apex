// Database.queryWithBinds and query of SELECT COUNT(), which countQuery runs.
insert new Account(Name = 'Sb Binds Count');
Map<String, Object> binds = new Map<String, Object>{ 'n' => 'Sb Binds Count' };
String q = 'SELECT COUNT() FROM Account WHERE Name = :n';
for (AccessLevel level : new List<AccessLevel>{ AccessLevel.USER_MODE }) {
  try {
    System.debug('queryWithBinds ' + Database.queryWithBinds(q, binds, level));
  } catch (Exception e) {
    System.debug('queryWithBinds ' + e.getTypeName() + ': ' + e.getMessage());
  }
  System.debug('countQueryWithBinds ' + Database.countQueryWithBinds(q, binds, level));
}
for (String other : new List<String>{
  '  select  count( )  from Account where Name = :n',
  'SELECT COUNT() FROM Account WHERE Name = :missing',
  'SELECT COUNT() FROM Account WHERE Nothing__c = :n',
  'SELECT COUNT(Id) FROM Account WHERE Name = :n'
}) {
  try {
    System.debug(other + ' ' + Database.queryWithBinds(other, binds, AccessLevel.USER_MODE));
  } catch (Exception e) {
    System.debug(other + ' ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
