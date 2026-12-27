// The runtime type an Object shows for the Ids, and the look-alike texts, that platform methods answer.
String k(Object o) {
    if (o == null) return 'null';
    try {
        Date d = (Date) o;
        return 'Date';
    } catch (System.TypeException e) {
        return e.getMessage().substringBetween('runtime type ', ' to ');
    }
}
class Box {
    public Id id;
    public String text;
}
System.debug('user ' + k(UserInfo.getUserId()) + ' ' + k(UserInfo.getProfileId()) + ' ' + k(UserInfo.getOrganizationId()));
System.debug('role ' + k(UserInfo.getUserRoleId()) + ' ' + k(UserInfo.getDefaultCurrency()));
Account a = new Account(Name = 'Sb');
Database.SaveResult saved = Database.insert(a);
System.debug('save result ' + k(saved.getId()));
Database.UpsertResult upserted = Database.upsert(a);
System.debug('upsert result ' + k(upserted.getId()));
Database.DeleteResult deleted = Database.delete(a);
System.debug('delete result ' + k(deleted.getId()));
System.debug('described ' + k(a.Id.getSObjectType().getDescribe().getName()) + ' ' + k(String.valueOf(a.Id).left(15)) + ' ' + k(String.valueOf(a.Id).substring(0)));
String s15 = '001000000000001';
System.debug('text methods ' + k(s15.trim()) + ' ' + k(String.join(new List<Id>{ s15 }, ',')) + ' ' + k(s15.toLowerCase()));
Box b = (Box) JSON.deserialize('{"id":"001000000000001","text":"001000000000001"}', Box.class);
System.debug('json object ' + k(b.id) + ' ' + k(b.text) + ' ' + b.id);
List<Id> parsed = (List<Id>) JSON.deserialize('["001000000000001"]', List<Id>.class);
System.debug('json list ' + k(parsed[0]));
Map<Id, Id> parsedMap = (Map<Id, Id>) JSON.deserialize('{"001000000000001":"001000000000001"}', Map<Id, Id>.class);
for (Object o : parsedMap.keySet()) System.debug('json map ' + k(o) + ' ' + k(parsedMap.values()[0]));
System.debug('json scalar ' + k(JSON.deserialize('"001000000000001"', Id.class)) + ' ' + k(JSON.deserialize('"001000000000001"', String.class)) + ' ' + k(JSON.deserializeUntyped('"001000000000001"')));
JSONParser p = JSON.createParser('"001000000000001"');
p.nextToken();
System.debug('parser ' + k(p.getIdValue()) + ' ' + k(p.getText()));
System.debug('new record id ' + k(Schema.Account.SObjectType.newSObject('001000000000001').Id));
Type t = Type.forName('Id');
System.debug('type ' + t);
