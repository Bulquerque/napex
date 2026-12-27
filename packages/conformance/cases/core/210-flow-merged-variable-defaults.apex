// A default that merges {!...} or names another resource, read in either order of declaration, with an input given, not given and given as null.
String show(Flow.Interview f, String name) {
    try {
        Object v = f.getVariableValue(name);
        String type = v instanceof Boolean ? 'Boolean' : v instanceof Decimal ? 'Decimal ' + ((Decimal) v).scale() : v instanceof Date ? 'Date' : v instanceof Datetime ? 'Datetime' : v instanceof String ? 'String' : 'none';
        return name + ' ' + type + ' ' + v;
    } catch (Exception e) {
        return name + ' ' + e.getTypeName() + ' ' + e.getMessage();
    }
}
void run(String label, Map<String, Object> inputs) {
    Flow.Interview f = Flow.Interview.createInterview('Sb_Default_Merge', inputs);
    try {
        f.start();
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName() + ' ' + e.getMessage());
        return;
    }
    for (String name : new List<String>{ 'aForward', 'bBack', 'cChain', 'dChain', 'eChain', 'zLater', 'gIn', 'vIn', 'hIn', 'iTypes', 'jWords', 'kWhole', 'lRef', 'lRefLater', 'oBool', 'pNum', 'qNum' }) {
        System.debug(label + ' ' + show(f, name));
    }
}
run('not given', new Map<String, Object>());
run('given', new Map<String, Object>{ 'vIn' => 'given' });
run('null', new Map<String, Object>{ 'vIn' => null });
