// A cycle is by identity, not equals, and names the value by its String form; a root collection is not counted.
public class Same {
    public String name;
    public Same child;
    public Boolean equals(Object o) { return o instanceof Same; }
    public Integer hashCode() { return 1; }
}
public class Loud {
    public Loud self;
    public override String toString() { return 'LOUD'; }
}
public class Box {
    public Box self;
    public List<Object> items;
    public List<Box> typedList;
    public Map<String, Object> byName;
}
void attempt(String label, Object value) {
    try {
        System.debug(label + ': ' + JSON.serialize(value));
    } catch (Exception e) {
        System.debug(label + ': ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
Same top = new Same();
top.name = 'top';
top.child = new Same();
top.child.name = 'child';
attempt('equal but distinct', top);
Loud loud = new Loud();
loud.self = loud;
attempt('own toString', loud);
attempt('own toString in list', new List<Object>{ loud });
Box box = new Box();
box.items = new List<Object>{ box };
attempt('list to object', box);
List<Object> first = new List<Object>{ 'x' };
List<Object> second = new List<Object>{ first };
first.add(second);
attempt('two lists', first);
Map<String, Object> ma = new Map<String, Object>();
Map<String, Object> mb = new Map<String, Object>{ 'back' => ma };
ma.put('go', mb);
attempt('two maps', ma);
Box deep = new Box();
deep.self = deep;
attempt('deep chain', new List<Object>{ 0, new Map<String, Object>{ 'k' => new List<Object>{ deep } } });
Box holder = new Box();
holder.byName = new Map<String, Object>();
holder.byName.put('again', holder.byName);
attempt('field map', holder);
Box far = new Box();
far.self = new Box();
far.self.self = new Box();
far.self.self.self = far.self;
attempt('below the root', far);
Box ids = new Box();
ids.items = new List<Object>{ 1.50, 'two', null, true, Date.newInstance(2020, 1, 2), ids };
attempt('mixed', ids);
List<Box> typed = new List<Box>{ new Box() };
typed[0].typedList = typed;
attempt('typed', typed);
