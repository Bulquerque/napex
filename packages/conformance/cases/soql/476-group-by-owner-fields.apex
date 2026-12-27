// Other fields of a polymorphic owner in an aggregate query, and the paths the org refuses.
insert new Group(Name = 'Aaa Sb Own Queue', Type = 'Queue');
insert new QueueSobject(QueueId = [SELECT Id FROM Group WHERE Name = 'Aaa Sb Own Queue'].Id, SobjectType = 'Case');
// next transaction
insert new List<Case>{
    new Case(Subject = 'mine'),
    new Case(Subject = 'queued', OwnerId = [SELECT Id FROM Group WHERE Name = 'Aaa Sb Own Queue'].Id)
};
Account acc = new Account(Name = 'Sb Own Account');
insert acc;
insert new List<Task>{ new Task(Subject = 'a', WhatId = acc.Id), new Task(Subject = 'b') };
for (String q : new List<String>{
    'SELECT Owner.Type, COUNT(Id) n FROM Case GROUP BY Owner.Type ORDER BY Owner.Type',
    'SELECT Owner.Type t, Owner.Name nm, COUNT(Id) n FROM Case GROUP BY Owner.Type, Owner.Name ORDER BY Owner.Type DESC',
    'SELECT Owner.Username, COUNT(Id) n FROM Case GROUP BY Owner.Username ORDER BY Owner.Username NULLS LAST',
    'SELECT COUNT(Id) n FROM Case GROUP BY Owner.Name ORDER BY Owner.Name',
    'SELECT MIN(Owner.Name) lo, COUNT(Owner.Name) c, COUNT_DISTINCT(Owner.Name) d FROM Case',
    'SELECT What.Name, COUNT(Id) n FROM Task GROUP BY What.Name ORDER BY What.Name',
    'SELECT What.Type, COUNT(Id) n FROM Task GROUP BY What.Type ORDER BY What.Type',
    'SELECT Owner.Name, COUNT(Id) FROM Case GROUP BY OwnerId',
    'SELECT COUNT(Id) FROM Case GROUP BY OwnerId ORDER BY Owner.Name',
    'SELECT COUNT(Id) FROM Case GROUP BY OwnerId HAVING Owner.Name != null',
    'SELECT Owner.Name, COUNT(Owner.Name) FROM Case GROUP BY Owner.Name',
    'SELECT Subject, Owner.Name, COUNT(Id) FROM Case GROUP BY Subject, Owner.Name ORDER BY Subject',
    'SELECT Owner.Nope, COUNT(Id) FROM Case GROUP BY Owner.Nope',
    'SELECT COUNT(Id) FROM Case GROUP BY Owner.Nope',
    'SELECT Nope, COUNT(Id) FROM Case GROUP BY Nope',
    'SELECT Account.Nope, COUNT(Id) FROM Case GROUP BY Account.Nope',
    'SELECT Owner.Nope FROM Case'
}) {
    System.debug(q);
    try {
        for (AggregateResult r : Database.query(q)) {
            Map<String, Object> m = r.getPopulatedFieldsAsMap();
            List<String> shown = new List<String>();
            for (String key : m.keySet()) {
                Object v = m.get(key);
                shown.add(key + '=' + (v == UserInfo.getName() || v == UserInfo.getUserName() ? 'me' : String.valueOf(v)));
            }
            System.debug(String.join(shown, ', '));
        }
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
}
// next transaction
delete [SELECT Id FROM Task];
delete [SELECT Id FROM Case];
delete [SELECT Id FROM Account WHERE Name = 'Sb Own Account'];
// next transaction
delete [SELECT Id FROM Group WHERE Name = 'Aaa Sb Own Queue'];
