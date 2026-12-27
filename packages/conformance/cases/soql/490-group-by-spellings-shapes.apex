// Spellings that differ only in case under two grouped fields, a relationship, ROLLUP, CUBE, HAVING, a picklist's spellings and an Id field.
void show(String label, String soql) {
    System.debug(label);
    List<String> lines = new List<String>();
    for (AggregateResult r : Database.query(soql)) {
        List<String> parts = new List<String>();
        for (String key : new List<String>{ 'a', 'b', 'n', 'd', 'lo', 'hi', 'ga', 'gb' }) {
            if (r.getPopulatedFieldsAsMap().containsKey(key)) parts.add(key + '=' + r.get(key));
        }
        lines.add(String.join(parts, ' '));
    }
    if (!soql.contains('ORDER BY')) lines.sort();
    for (String line : lines) System.debug(line);
}
List<Sb_Nest__c> peers = new List<Sb_Nest__c>{
    new Sb_Nest__c(Name = 'gbs-peer', Note__c = 'North'),
    new Sb_Nest__c(Name = 'gbs-peer', Note__c = 'NORTH'),
    new Sb_Nest__c(Name = 'gbs-peer', Note__c = 'south')
};
insert peers;
insert new List<Sb_Nest__c>{
    new Sb_Nest__c(Name = 'gbs', Code__c = 'red', Note__c = 'one', Peer__c = peers[1].Id),
    new Sb_Nest__c(Name = 'gbs', Code__c = 'RED', Note__c = 'two', Peer__c = peers[0].Id),
    new Sb_Nest__c(Name = 'gbs', Code__c = 'Red', Note__c = 'ONE', Peer__c = peers[2].Id),
    new Sb_Nest__c(Name = 'gbs', Code__c = 'blue', Note__c = 'One', Peer__c = peers[0].Id),
    new Sb_Nest__c(Name = 'gbs', Code__c = null, Note__c = 'TWO')
};
String from_x = ' FROM Sb_Nest__c WHERE Name = \'gbs\' ';
show('two fields', 'SELECT Code__c a, Note__c b, COUNT(Id) n' + from_x + 'GROUP BY Code__c, Note__c');
show('two fields swapped', 'SELECT Code__c a, Note__c b, COUNT(Id) n' + from_x + 'GROUP BY Note__c, Code__c');
show('two fields ordered', 'SELECT Code__c a, Note__c b, COUNT(Id) n' + from_x + 'GROUP BY Code__c, Note__c ORDER BY Note__c, Code__c');
show('relationship', 'SELECT Peer__r.Note__c a, COUNT(Id) n' + from_x + 'GROUP BY Peer__r.Note__c');
show('field and relationship', 'SELECT Code__c a, Peer__r.Note__c b, COUNT(Id) n' + from_x + 'GROUP BY Code__c, Peer__r.Note__c');
show('rollup', 'SELECT Code__c a, Note__c b, COUNT(Id) n, GROUPING(Code__c) ga, GROUPING(Note__c) gb' + from_x + 'GROUP BY ROLLUP(Code__c, Note__c)');
show('rollup reversed', 'SELECT Code__c a, Note__c b, COUNT(Id) n' + from_x + 'GROUP BY ROLLUP(Note__c, Code__c)');
show('cube', 'SELECT Code__c a, Note__c b, COUNT(Id) n, GROUPING(Code__c) ga, GROUPING(Note__c) gb' + from_x + 'GROUP BY CUBE(Code__c, Note__c)');
show('having equals', 'SELECT Code__c a, COUNT(Id) n' + from_x + 'GROUP BY Code__c HAVING Code__c = \'rEd\'');
show('having not', 'SELECT Code__c a, COUNT(Id) n' + from_x + 'GROUP BY Code__c HAVING Code__c != \'RED\'');
show('having in', 'SELECT Code__c a, COUNT(Id) n' + from_x + 'GROUP BY Code__c HAVING Code__c IN (\'RED\', \'Blue\')');
show('having like', 'SELECT Code__c a, COUNT(Id) n' + from_x + 'GROUP BY Code__c HAVING Code__c LIKE \'R%\'');
show('having count', 'SELECT Code__c a, COUNT_DISTINCT(Note__c) d, MIN(Note__c) lo, MAX(Note__c) hi' + from_x + 'GROUP BY Code__c HAVING COUNT_DISTINCT(Note__c) = 2');
show('order by count', 'SELECT Code__c a, COUNT(Id) n' + from_x + 'GROUP BY Code__c ORDER BY COUNT(Id) DESC, Code__c');
show('order by max', 'SELECT Code__c a, MAX(Note__c) hi' + from_x + 'GROUP BY Code__c ORDER BY MAX(Note__c), Code__c');
insert new List<Sb_Nest__c>{
    new Sb_Nest__c(Name = 'gbp', Shade__c = 'PLAIN'),
    new Sb_Nest__c(Name = 'gbp', Shade__c = 'Plain'),
    new Sb_Nest__c(Name = 'gbp', Shade__c = 'damp'),
    new Sb_Nest__c(Name = 'gbp', Shade__c = 'zeta')
};
show('picklist', 'SELECT Shade__c a, COUNT(Id) n FROM Sb_Nest__c WHERE Name = \'gbp\' GROUP BY Shade__c');
show('picklist aggregates', 'SELECT COUNT_DISTINCT(Shade__c) d, MIN(Shade__c) lo, MAX(Shade__c) hi FROM Sb_Nest__c WHERE Name = \'gbp\'');
List<Sb_Nest__c> many = new List<Sb_Nest__c>();
for (Integer i = 0; i < 70; i++) many.add(new Sb_Nest__c(Name = 'gbi-peer'));
insert many;
List<Sb_Nest__c> kids = new List<Sb_Nest__c>();
for (Sb_Nest__c p : many) kids.add(new Sb_Nest__c(Name = 'gbi', Peer__c = p.Id));
insert kids;
Set<String> exact = new Set<String>();
Set<String> folded = new Set<String>();
for (Sb_Nest__c p : many) {
    String short_x = String.valueOf(p.Id).substring(0, 15);
    exact.add(short_x);
    folded.add(short_x.toLowerCase());
}
System.debug(folded.size() < exact.size());
System.debug([SELECT Peer__c, COUNT(Id) n FROM Sb_Nest__c WHERE Name = 'gbi' GROUP BY Peer__c].size());
System.debug([SELECT Id FROM Sb_Nest__c WHERE Name = 'gbi-peer' GROUP BY Id].size());
System.debug([SELECT COUNT_DISTINCT(Peer__c) d FROM Sb_Nest__c WHERE Name = 'gbi'][0].get('d'));
