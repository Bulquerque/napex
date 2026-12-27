// GROUP BY Owner.Name on objects a queue can own, inline and dynamic.
insert new List<Group>{ new Group(Name = 'Aaa Sb Own Queue', Type = 'Queue'), new Group(Name = 'Zzz Sb Own Queue', Type = 'Queue') };
List<QueueSobject> supported = new List<QueueSobject>();
for (Group g : [SELECT Id FROM Group WHERE Name LIKE '%Sb Own Queue']) {
    supported.add(new QueueSobject(QueueId = g.Id, SobjectType = 'Case'));
    supported.add(new QueueSobject(QueueId = g.Id, SobjectType = 'Sb_Place__c'));
}
insert supported;
// next transaction
Map<String, Id> q = new Map<String, Id>();
for (Group g : [SELECT Id, Name FROM Group WHERE Name LIKE '%Sb Own Queue']) q.put(g.Name.left(3), g.Id);
insert new List<Case>{
    new Case(Subject = 'mine'),
    new Case(Subject = 'mine too'),
    new Case(Subject = 'first queue', OwnerId = q.get('Aaa')),
    new Case(Subject = 'last queue', OwnerId = q.get('Zzz'))
};
insert new List<Sb_Place__c>{
    new Sb_Place__c(Name = 'mine'),
    new Sb_Place__c(Name = 'first queue', OwnerId = q.get('Aaa')),
    new Sb_Place__c(Name = 'last queue', OwnerId = q.get('Zzz'))
};
String me = UserInfo.getName();
System.debug('case inline');
for (AggregateResult r : [SELECT OwnerId, Owner.Name, COUNT(Id) FROM Case GROUP BY OwnerId, Owner.Name ORDER BY Owner.Name]) {
    String name = (String) r.get('Name');
    System.debug((name == me ? 'me' : name) + ' ' + r.get('expr0') + ' ' + (r.get('OwnerId') == UserInfo.getUserId()));
}
System.debug('case descending');
for (AggregateResult r : [SELECT Owner.Name n, COUNT(Id) c FROM Case GROUP BY Owner.Name ORDER BY Owner.Name DESC]) {
    System.debug((r.get('n') == me ? 'me' : (String) r.get('n')) + ' ' + r.get('c'));
}
System.debug('custom inline');
for (AggregateResult r : [SELECT OwnerId, Owner.Name, COUNT(Id) FROM Sb_Place__c GROUP BY OwnerId, Owner.Name ORDER BY Owner.Name]) {
    System.debug((r.get('Name') == me ? 'me' : (String) r.get('Name')) + ' ' + r.get('expr0'));
}
System.debug('case dynamic');
List<AggregateResult> rows = Database.query('SELECT OwnerId, Owner.Name, COUNT(Id) FROM Case GROUP BY OwnerId, Owner.Name ORDER BY Owner.Name');
for (AggregateResult r : rows) {
    Map<String, Object> m = r.getPopulatedFieldsAsMap();
    System.debug(new List<String>(m.keySet()));
    System.debug(m.get('Name') == me ? 'me' : (String) m.get('Name'));
}
for (String key : new List<String>{ 'name', 'NAME', 'Owner.Name' }) {
    try {
        System.debug(key + ' ' + (rows[0].get(key) != null));
    } catch (Exception e) {
        System.debug(key + ' ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
System.debug('unordered');
List<String> unordered = new List<String>();
for (AggregateResult r : Database.query('SELECT Owner.Name, COUNT(Id) FROM Sb_Place__c GROUP BY Owner.Name')) {
    unordered.add((r.get('Name') == me ? 'me' : (String) r.get('Name')) + ' ' + r.get('expr0'));
}
unordered.sort();
System.debug(unordered);
System.debug('where and having');
System.debug(Database.query('SELECT Owner.Name, COUNT(Id) FROM Case WHERE Owner.Name = \'Aaa Sb Own Queue\' GROUP BY Owner.Name'));
System.debug(Database.query('SELECT Owner.Name, COUNT(Id) FROM Case GROUP BY Owner.Name HAVING Owner.Name LIKE \'Zzz%\''));
// next transaction
delete [SELECT Id FROM Case];
delete [SELECT Id FROM Sb_Place__c];
// next transaction
delete [SELECT Id FROM Group WHERE Name LIKE '%Sb Own Queue'];
