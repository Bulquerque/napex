// A queue's fields through Owner, two grouped columns of one name, and the name an error gives a parent's field.
insert new Group(Name = 'Aaa Sb Own Queue', DeveloperName = 'Aaa_Sb_Own_Dev', Type = 'Queue');
insert new QueueSobject(QueueId = [SELECT Id FROM Group WHERE Name = 'Aaa Sb Own Queue'].Id, SobjectType = 'Case');
// next transaction
insert new Case(Subject = 'queued', OwnerId = [SELECT Id FROM Group WHERE Name = 'Aaa Sb Own Queue'].Id);
insert new Account(Name = 'Sb Own Account');
for (Case c : [SELECT Owner.Name, Owner.Type, Owner.Username, Owner.Alias, Owner.Email, Owner.FirstName, Owner.LastName, Owner.ProfileId FROM Case]) {
    System.debug(c.Owner.Name + '|' + c.Owner.Type + '|' + c.Owner.Username + '|' + c.Owner.Alias + '|' + c.Owner.Email + '|' + c.Owner.FirstName + '|' + c.Owner.LastName + '|' + c.Owner.ProfileId);
    System.debug(new List<String>(c.Owner.getPopulatedFieldsAsMap().keySet()));
}
System.debug([SELECT COUNT() FROM Case WHERE Owner.Username = 'Aaa Sb Own Queue']);
System.debug([SELECT COUNT() FROM Case WHERE Owner.Username = null]);
for (String q : new List<String>{
    'SELECT Owner.Alias, Owner.Email, Owner.LastName, COUNT(Id) n FROM Case GROUP BY Owner.Alias, Owner.Email, Owner.LastName',
    'SELECT Name, Owner.Name, COUNT(Id) n FROM Account WHERE Name = \'Sb Own Account\' GROUP BY Name, Owner.Name',
    'SELECT Name, Owner.Name o, COUNT(Id) n FROM Account WHERE Name = \'Sb Own Account\' GROUP BY Name, Owner.Name',
    'select owner.name, count(Id) n from case group by owner.name',
    'SELECT account.name, COUNT(Id) FROM Contact GROUP BY AccountId',
    'SELECT COUNT(Id) FROM Contact GROUP BY AccountId ORDER BY account.name',
    'SELECT account.name, COUNT(account.name) FROM Contact GROUP BY account.name'
}) {
    try {
        for (AggregateResult r : Database.query(q)) {
            Map<String, Object> m = r.getPopulatedFieldsAsMap();
            List<String> shown = new List<String>();
            for (String key : m.keySet()) shown.add(key + '=' + (m.get(key) == UserInfo.getName() ? 'me' : String.valueOf(m.get(key))));
            System.debug(String.join(shown, ', '));
        }
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
}
// next transaction
delete [SELECT Id FROM Case];
delete [SELECT Id FROM Account WHERE Name = 'Sb Own Account'];
// next transaction
delete [SELECT Id FROM Group WHERE Name = 'Aaa Sb Own Queue'];
