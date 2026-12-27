// System.equals of enums, collections, records, tokens and objects: an override is called on the first argument.
enum Color { RED, GREEN }
enum Colour { RED, GREEN }
class Plain {
}
class Keyed {
    String name;
    Keyed(String name) {
        this.name = name;
    }
    public Boolean equals(Object other) {
        System.debug('equals called on ' + name);
        return other instanceof Keyed;
    }
    public Integer hashCode() {
        return 1;
    }
}
System.debug('enum ' + System.equals(Color.RED, Color.RED) + ' ' + System.equals(Color.RED, Color.GREEN) + ' ' + System.equals(Color.RED, Colour.RED));
System.debug('enum text ' + System.equals(Color.RED, 'RED') + ' ' + System.equals('RED', Color.RED));
System.debug('list ' + System.equals(new List<Integer>{ 1 }, new List<Integer>{ 1 }) + ' ' + System.equals(new List<Integer>{ 1 }, new List<Integer>{ 2 }) + ' ' + System.equals(new List<Integer>(), new List<String>()));
System.debug('list set ' + System.equals(new List<Integer>{ 1 }, new Set<Integer>{ 1 }));
System.debug('set ' + System.equals(new Set<Integer>{ 1, 2 }, new Set<Integer>{ 2, 1 }));
System.debug('map ' + System.equals(new Map<String, Integer>{ 'a' => 1 }, new Map<String, Integer>{ 'a' => 1 }) + ' ' + System.equals(new Map<String, Integer>{ 'a' => 1 }, new Map<String, Integer>{ 'A' => 1 }));
System.debug('record ' + System.equals(new Account(Name = 'x'), new Account(Name = 'x')) + ' ' + System.equals(new Account(Name = 'x'), new Account(Name = 'y')) + ' ' + System.equals(new Account(), new Contact()));
System.debug('token ' + System.equals(Account.SObjectType, Account.SObjectType) + ' ' + System.equals(Account.SObjectType, Contact.SObjectType) + ' ' + System.equals(Account.Name, Account.Name) + ' ' + System.equals(Account.Name, Contact.Name));
System.debug('type ' + System.equals(Account.class, Account.class) + ' ' + System.equals(Account.class, Contact.class));
Plain p = new Plain();
System.debug('plain ' + System.equals(p, p) + ' ' + System.equals(p, new Plain()));
Keyed first = new Keyed('first');
Keyed second = new Keyed('second');
System.debug('keyed ' + System.equals(first, second));
System.debug('keyed itself ' + System.equals(first, first));
System.debug('keyed plain ' + System.equals(first, p));
System.debug('plain keyed ' + System.equals(p, first));
System.debug('keyed null ' + System.equals(first, null));
Object held = first;
System.debug('held ' + held.equals(second));
System.debug('held null ' + held.equals(null));
System.debug('held hash ' + held.hashCode());
System.debug('method null ' + first.equals(null));
