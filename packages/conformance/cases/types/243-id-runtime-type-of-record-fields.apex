// The runtime type an Object shows for the Ids of records: the Id and reference fields, direct and through get, a query and a parent.
String k(Object o) {
    if (o == null) return 'null';
    try {
        Date d = (Date) o;
        return 'Date';
    } catch (System.TypeException e) {
        return e.getMessage().substringBetween('runtime type ', ' to ');
    }
}
Account a = new Account(Name = '001000000000001');
insert a;
System.debug('inserted ' + k(a.Id) + ' ' + k(a.get('Id')) + ' ' + k(a.get('id')));
System.debug('text field ' + k(a.Name) + ' ' + k(a.get('Name')));
Object o = a.Id;
System.debug('boxed ' + k(o) + ' ' + (o instanceof Id) + ' ' + (o instanceof String));
Contact c = new Contact(LastName = 'Sb', AccountId = a.Id);
insert c;
System.debug('reference ' + k(c.AccountId) + ' ' + k(c.get('AccountId')));
String text = a.Id;
Contact fromText = new Contact(LastName = 'Sb', AccountId = text);
System.debug('reference from text ' + k(fromText.AccountId) + ' ' + k(fromText.get('AccountId')));
fromText.put('AccountId', text);
System.debug('put text ' + k(fromText.AccountId) + ' ' + k(fromText.get('AccountId')));
Object textObject = text;
fromText.put('AccountId', textObject);
System.debug('put boxed text ' + k(fromText.AccountId) + ' ' + k(fromText.get('AccountId')));
Contact literal = new Contact(AccountId = '001000000000001');
System.debug('literal reference ' + k(literal.AccountId) + ' ' + literal.AccountId);
a.Name = a.Id;
System.debug('id in a text field ' + k(a.Name) + ' ' + k(a.get('Name')));
SObject generic = new Account(Id = text);
System.debug('constructed ' + k(generic.Id) + ' ' + k(generic.get('Id')));
Contact q = [SELECT Id, AccountId, Account.Id, Account.Name FROM Contact WHERE Id = :c.Id];
System.debug('queried ' + k(q.Id) + ' ' + k(q.AccountId) + ' ' + k(q.get('Id')) + ' ' + k(q.get('AccountId')));
System.debug('parent ' + k(q.Account.Id) + ' ' + k(q.getSObject('Account').get('Id')) + ' ' + k(q.Account.Name));
System.debug('owner ' + k([SELECT OwnerId FROM Account WHERE Id = :a.Id].OwnerId));
AggregateResult ar = [SELECT AccountId, MAX(Id) top, COUNT(Id) n FROM Contact WHERE Id = :c.Id GROUP BY AccountId];
System.debug('aggregate ' + k(ar.get('AccountId')) + ' ' + k(ar.get('top')));
System.debug('populated ' + k(q.getPopulatedFieldsAsMap().get('Id')) + ' ' + k(q.getPopulatedFieldsAsMap().get('AccountId')));
Account copy = a.clone(true);
System.debug('clone ' + k(copy.Id) + ' ' + k(a.clone().Id));
Account fromJson = (Account) JSON.deserialize('{"Id":"001000000000001AAA"}', Account.class);
System.debug('json record ' + k(fromJson.Id) + ' ' + k(fromJson.get('Id')));
Account round = (Account) JSON.deserialize(JSON.serialize(a), Account.class);
System.debug('json round ' + k(round.Id));
Account strict = (Account) JSON.deserializeStrict('{"Id":"001000000000001AAA"}', Account.class);
System.debug('json strict ' + k(strict.Id));
Map<String, Object> untyped = (Map<String, Object>) JSON.deserializeUntyped(JSON.serialize(a));
System.debug('json untyped ' + k(untyped.get('Id')));
