// Whether a copy, a clone, a method or a record field keeps the runtime type of an Id.
String k(Object o) {
    if (o == null) return 'null';
    try {
        Date d = (Date) o;
        return 'Date';
    } catch (System.TypeException e) {
        return e.getMessage().substringBetween('runtime type ', ' to ');
    }
}
class Ids {
    public List<Id> make(String s) { return new List<Id>{ s }; }
    public Id first(List<Id> all) { return all[0]; }
}
String s15 = '001000000000001';
Id i = s15;
List<Id> ids = new List<Id>{ i };
String each(List<Object> all) {
    String out = '';
    for (Object o : all) out += ' ' + k(o);
    return out;
}
List<String> texts = new List<String>();
texts.addAll(ids);
System.debug('string addAll' + each((List<Object>) texts));
List<Object> objects = new List<Object>();
objects.addAll(ids);
System.debug('object addAll' + each(objects));
System.debug('clone' + each((List<Object>) ids.clone()));
List<Id> back = new List<Id>(ids);
System.debug('id copy' + each((List<Object>) back));
Set<Object> objectSet = new Set<Object>();
objectSet.add(i);
for (Object o : objectSet.clone()) System.debug('set clone ' + k(o));
System.debug('returned ' + each((List<Object>) new Ids().make(s15)) + ' ' + k(new Ids().first(ids)));
Map<String, Object> m = new Map<String, Object>{ 'a' => i };
for (Object o : m.clone().values()) System.debug('map clone values ' + k(o));
System.debug('map clone get ' + k(m.clone().get('a')));
System.debug('remove ' + k(ids.clone().remove(0)) + ' ' + k(m.remove('a')));
Object boxed = i;
Account a = new Account();
a.put('Name', boxed);
System.debug('put id in text ' + k(a.get('Name')) + ' ' + k(a.Name));
System.debug('valueOf text ' + k(String.valueOf(boxed)) + ' ' + k(((String) boxed).trim()));
String s = null;
System.debug('coalesce ' + k(s ?? i) + ' ' + k(i ?? s15));
System.debug('safe ' + k(i?.to15()) + ' ' + k(String.escapeSingleQuotes(i)));
