// What JSONGenerator.writeObject says and leaves written when the value holds itself.
public class Node { public String name = 'n'; public Node self; }
Node n = new Node();
n.self = n;
List<Object> l = new List<Object>{ 1 };
l.add(l);
Map<String, Object> m = new Map<String, Object>{ 'a' => 1 };
m.put('m', m);
for (Object value : new List<Object>{ n, l, m }) {
    JSONGenerator g = JSON.createGenerator(false);
    try {
        g.writeObject(value);
        System.debug('wrote');
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
    try {
        System.debug(g.getAsString());
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
}
JSONGenerator f = JSON.createGenerator(true);
f.writeStartObject();
try {
    f.writeObjectField('f', n);
    System.debug('wrote');
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
try {
    System.debug(f.getAsString());
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
