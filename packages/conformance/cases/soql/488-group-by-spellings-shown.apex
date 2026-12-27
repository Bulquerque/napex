// GROUP BY values that differ only in case are one group; which spelling its column shows, over insert orders, updates, deletes, an indexed field and ORDER BY.
void show(String label, String soql) {
    List<String> seen = new List<String>();
    for (AggregateResult r : Database.query(soql)) seen.add(r.get('v') + ' ' + r.get('n'));
    seen.sort();
    System.debug(label + ' : ' + String.join(seen, ','));
}
Map<String, List<String>> orders = new Map<String, List<String>>{
    'o1' => new List<String>{ 'abc', 'ABC', 'Abc' },
    'o2' => new List<String>{ 'ABC', 'Abc', 'abc' },
    'o3' => new List<String>{ 'Abc', 'abc', 'ABC' },
    'o4' => new List<String>{ 'abc', 'Abc', 'ABC' },
    'o5' => new List<String>{ 'ABC', 'abc', 'Abc' },
    'o6' => new List<String>{ 'Abc', 'ABC', 'abc' },
    'most' => new List<String>{ 'abc', 'ABC', 'ABC', 'ABC' }
};
List<Sb_Nest__c> rows = new List<Sb_Nest__c>();
for (String scope : orders.keySet()) {
    for (String v : orders.get(scope)) rows.add(new Sb_Nest__c(Name = 'gbc-' + scope, Note__c = v));
}
insert rows;
for (String scope : orders.keySet()) {
    String head = 'SELECT Note__c v, COUNT(Id) n FROM Sb_Nest__c WHERE Name = \'gbc-' + scope + '\' GROUP BY Note__c';
    show(scope, head);
    show(scope + ' ordered', head + ' ORDER BY Note__c');
    show(scope + ' desc', head + ' ORDER BY Note__c DESC');
}
show('indexed', 'SELECT Name v, COUNT(Id) n FROM Sb_Nest__c WHERE Note__c = \'abc\' AND Name IN (\'gbc-o1\', \'gbc-o2\') GROUP BY Name');
List<Account> accounts = new List<Account>{ new Account(Name = 'gbc acme', Site = 'x'), new Account(Name = 'GBC ACME', Site = 'X'), new Account(Name = 'Gbc Acme', Site = 'x') };
insert accounts;
show('account name', 'SELECT Name v, COUNT(Id) n FROM Account WHERE Name = \'gbc acme\' GROUP BY Name');
show('account site', 'SELECT Site v, COUNT(Id) n FROM Account WHERE Name = \'gbc acme\' GROUP BY Site');
Sb_Nest__c a = new Sb_Nest__c(Name = 'gbc-late', Note__c = 'first');
Sb_Nest__c b = new Sb_Nest__c(Name = 'gbc-late', Note__c = 'ABC');
Sb_Nest__c c = new Sb_Nest__c(Name = 'gbc-late', Note__c = 'Abc');
insert a;
insert b;
insert c;
a.Note__c = 'abc';
update a;
String late = 'SELECT Note__c v, COUNT(Id) n FROM Sb_Nest__c WHERE Name = \'gbc-late\' GROUP BY Note__c';
show('updated last', late);
show('where equals', 'SELECT Note__c v, COUNT(Id) n FROM Sb_Nest__c WHERE Name = \'gbc-late\' AND Note__c = \'aBC\' GROUP BY Note__c');
show('without the first', 'SELECT Note__c v, COUNT(Id) n FROM Sb_Nest__c WHERE Name = \'gbc-late\' AND Id != \'' + a.Id + '\' GROUP BY Note__c');
delete a;
show('first deleted', late);
undelete a;
show('first undeleted', late);
b.Note__c = 'aBc';
update b;
show('middle rewritten', late);
