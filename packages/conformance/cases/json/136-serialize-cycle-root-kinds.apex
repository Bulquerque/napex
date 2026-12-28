// Which value a cycle message names when the root is a set, and the reference chain a generator adds for each kind of root.
public class Box {
    public Set<Object> tags;
    public Box self;
    public override String toString() { return 'BOX'; }
}
void attempt(String label, Object value) {
    try {
        System.debug(label + ': ' + JSON.serialize(value));
    } catch (JSONException e) {
        System.debug(label + ': ' + e.getMessage());
    }
    JSONGenerator g = JSON.createGenerator(false);
    try {
        g.writeObject(value);
    } catch (JSONException e) {
        System.debug(label + ' written: ' + e.getMessage());
    }
    System.debug(g.getAsString());
    JSONGenerator f = JSON.createGenerator(false);
    f.writeStartObject();
    try {
        f.writeObjectField('f', value);
    } catch (JSONException e) {
        System.debug(label + ' field: ' + e.getMessage());
    }
    System.debug(f.getAsString());
}
Box box = new Box();
box.tags = new Set<Object>();
box.tags.add('a');
box.tags.add(box);
attempt('set', box.tags);
Box n = new Box();
n.self = n;
attempt('list', new List<Box>{ new Box(), n });
attempt('typed map', new Map<Integer, Box>{ 7 => n });
attempt('quoted key', new Map<String, Object>{ 'a"b' => n });
