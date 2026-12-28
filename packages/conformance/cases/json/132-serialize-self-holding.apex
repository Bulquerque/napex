// JSON.serialize of an object, List or Map that holds itself throws a JSONException naming the repeated value.
public class Node { public String name = 'n'; public Node self; }
public class Pair { public String name; public Pair other; public List<Object> items; public Map<String, Object> entries; }
void attempt(String label, Object value) {
    try {
        System.debug(label + ': ' + JSON.serialize(value));
    } catch (Exception e) {
        System.debug(label + ': ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
Node n = new Node();
n.self = n;
attempt('self', n);
Pair a = new Pair();
a.name = 'a';
Pair b = new Pair();
b.name = 'b';
a.other = b;
b.other = a;
attempt('two objects', a);
Pair c = new Pair();
c.items = new List<Object>{ 1, c };
attempt('through list', c);
Pair d = new Pair();
d.entries = new Map<String, Object>{ 'd' => d };
attempt('through map', d);
List<Object> l = new List<Object>();
l.add(l);
attempt('list itself', l);
Map<String, Object> m = new Map<String, Object>();
m.put('m', m);
attempt('map itself', m);
List<Object> wrapped = new List<Object>{ new Map<String, Object>{ 'n' => n } };
attempt('nested', wrapped);
try {
    JSON.serialize(n, true);
} catch (JSONException e) {
    System.debug('suppress: ' + e.getMessage());
}
try {
    JSON.serializePretty(n);
} catch (JSONException e) {
    System.debug('pretty: ' + e.getMessage());
}
try {
    JSON.serializePretty(a, true);
} catch (JSONException e) {
    System.debug('pretty suppress: ' + e.getMessage());
}
attempt('after', 'still works');
