// A value held twice without a cycle serializes each time, and a long chain of objects has no depth limit.
public class Leaf { public Integer x = 1; }
public class Holder { public Leaf one; public Leaf two; public List<Leaf> many; public Map<String, Leaf> byName; }
public class Chain { public Chain next; }
Leaf leaf = new Leaf();
Holder h = new Holder();
h.one = leaf;
h.two = leaf;
h.many = new List<Leaf>{ leaf, leaf };
h.byName = new Map<String, Leaf>{ 'a' => leaf, 'b' => leaf };
System.debug(JSON.serialize(h));
System.debug(JSON.serializePretty(h));
List<Object> shared = new List<Object>{ 1 };
System.debug(JSON.serialize(new List<Object>{ shared, shared, new Map<String, Object>{ 's' => shared } }));
for (Integer depth : new List<Integer>{ 30, 100, 900, 1100 }) {
    Chain head = new Chain();
    for (Integer i = 1; i < depth; i++) {
        Chain link = new Chain();
        link.next = head;
        head = link;
    }
    try {
        System.debug(depth + ': ' + JSON.serialize(head).length());
    } catch (Exception e) {
        System.debug(depth + ': ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
