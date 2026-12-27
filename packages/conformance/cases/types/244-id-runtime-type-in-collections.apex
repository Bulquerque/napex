// The runtime type an Object shows for an Id taken out of a List, a Set and a Map.
String k(Object o) {
    if (o == null) return 'null';
    try {
        Date d = (Date) o;
        return 'Date';
    } catch (System.TypeException e) {
        return e.getMessage().substringBetween('runtime type ', ' to ');
    }
}
Account a = new Account(Name = 'Sb');
insert a;
String s15 = '001000000000001';
Id i = s15;
List<Id> ids = new List<Id>{ s15 };
ids.add(s15);
ids.add(0, '001000000000002');
ids.set(1, '001000000000003');
System.debug('list of id ' + k(ids[0]) + ' ' + k(ids[1]) + ' ' + k(ids[2]) + ' ' + k(ids.get(0)));
ids[2] = s15;
System.debug('indexed ' + k(ids[2]) + ' ' + ids[2]);
for (Object o : ids) { System.debug('loop ' + k(o)); break; }
List<String> texts = new List<String>{ i };
texts.add(i);
System.debug('list of string ' + k(texts[0]) + ' ' + k(texts[1]));
List<Object> objects = new List<Object>{ i, s15 };
objects.add(i);
objects.add(s15);
System.debug('list of object ' + k(objects[0]) + ' ' + k(objects[1]) + ' ' + k(objects[2]) + ' ' + k(objects[3]));
List<String> added = new List<String>();
added.addAll(ids);
System.debug('addAll ' + k(added[0]));
Set<Id> idSet = new Set<Id>{ s15 };
idSet.add('001000000000002');
for (Object o : idSet) System.debug('set of id ' + k(o));
System.debug('from set ' + k(new List<Id>(idSet)[0]));
Set<String> textSet = new Set<String>{ i };
for (Object o : textSet) System.debug('set of string ' + k(o));
Set<Object> objectSet = new Set<Object>{ i };
for (Object o : objectSet) System.debug('set of object ' + k(o));
Map<Id, Id> byId = new Map<Id, Id>();
byId.put(s15, s15);
for (Object o : byId.keySet()) System.debug('key ' + k(o));
System.debug('value ' + k(byId.values()[0]) + ' ' + k(byId.get(s15)));
Map<Id, Id> built = new Map<Id, Id>{ s15 => s15 };
for (Object o : built.keySet()) System.debug('built key ' + k(o) + ' ' + k(built.values()[0]));
Map<String, Object> byText = new Map<String, Object>{ i => i };
byText.put('t', s15);
for (Object o : byText.keySet()) System.debug('text key ' + k(o));
System.debug('object value ' + k(byText.values()[0]) + ' ' + k(byText.get('t')));
Map<Id, Account> accounts = new Map<Id, Account>([SELECT Id FROM Account WHERE Id = :a.Id]);
for (Object o : accounts.keySet()) System.debug('query map key ' + k(o));
Map<Id, Account> fromList = new Map<Id, Account>(new List<Account>{ a });
for (Object o : fromList.keySet()) System.debug('list map key ' + k(o));
Map<Id, Account> putList = new Map<Id, Account>();
putList.putAll(new List<Account>{ a });
for (Object o : putList.keySet()) System.debug('putAll key ' + k(o));
List<Id> assigned = new List<String>{ s15 };
System.debug('list of string held as list of id ' + k(assigned[0]) + ' ' + k(((List<Object>) assigned)[0]));
assigned.add(i);
System.debug('added to it ' + k(assigned[1]));
List<String> strs = new List<String>{ s15 };
List<Id> castIds = (List<Id>) strs;
System.debug('cast list ' + k(castIds[0]) + ' ' + k(strs[0]));
Id first = castIds[0];
System.debug('read into an id ' + k(first) + ' ' + first);
System.debug('shown ' + ids + ' ' + objects);
