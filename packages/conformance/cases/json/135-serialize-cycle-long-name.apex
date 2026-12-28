// The object a cycle message names is shortened from the left once its text passes a length.
public class Named {
    public Named self;
    public String text;
    public override String toString() { return text; }
}
for (String text : new List<String>{ '', 'a'.repeat(5) + 'b'.repeat(94), 'a'.repeat(5) + 'b'.repeat(95), 'a'.repeat(5) + 'b'.repeat(96), 'a'.repeat(300) + 'end', 'line\none', null }) {
    Named n = new Named();
    n.self = n;
    n.text = text;
    try {
        JSON.serialize(n);
    } catch (JSONException e) {
        System.debug(e.getMessage());
        System.debug(e.getMessage().length());
    }
}
public class Tagged {
    public Set<Object> tags;
}
Tagged t = new Tagged();
t.tags = new Set<Object>();
t.tags.add(t);
try {
    System.debug(JSON.serialize(t));
} catch (JSONException e) {
    System.debug(e.getMessage());
}
