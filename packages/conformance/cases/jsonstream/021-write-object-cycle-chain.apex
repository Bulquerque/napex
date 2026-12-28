// What a generator says and keeps when writeObject meets an object that holds itself, at several depths.
public class Box {
    public Box self;
    public List<Object> items;
    public Map<String, Object> byName;
    public Integer z;
}
void attempt(Object value) {
    JSONGenerator g = JSON.createGenerator(false);
    try {
        g.writeObject(value);
        System.debug('wrote');
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
    System.debug(g.getAsString());
}
Box n = new Box();
n.self = n;
n.z = 1;
attempt(new List<Object>{ 0, n });
attempt(new Map<String, Object>{ 'first' => 1, 'k' => n, 'last' => 2 });
attempt(new List<Object>{ 0, new Map<String, Object>{ 'k' => new List<Object>{ 1, n } } });
Box holder = new Box();
holder.items = new List<Object>{ 1, holder };
attempt(holder);
Box mapped = new Box();
mapped.byName = new Map<String, Object>{ 'a' => 1 };
mapped.byName.put('me', mapped.byName);
attempt(mapped);
attempt(new List<Object>{ 'r', mapped });
List<Object> first = new List<Object>{ 'x' };
List<Object> second = new List<Object>{ first };
first.add(second);
attempt(first);
Map<String, Object> ma = new Map<String, Object>{ 'p' => 1 };
Map<String, Object> mb = new Map<String, Object>{ 'q' => 2, 'back' => ma };
ma.put('go', mb);
ma.put('r', 3);
attempt(ma);
JSONGenerator h = JSON.createGenerator(false);
try {
    h.writeObject(n);
} catch (JSONException e) {
    System.debug('caught');
}
try {
    h.writeNumber(5);
    System.debug(h.getAsString());
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
for (Integer named : new List<Integer>{ 1, 2 }) {
    JSONGenerator p = JSON.createGenerator(true);
    p.writeStartObject();
    if (named == 2) {
        p.writeNumberField('a', 1);
    }
    p.writeFieldName('b');
    System.debug(p.getAsString());
}
