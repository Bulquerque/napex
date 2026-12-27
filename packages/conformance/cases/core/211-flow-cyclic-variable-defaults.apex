// Defaults that merge each other, and one that merges itself.
String show(Flow.Interview f, String name) {
    try {
        Object v = f.getVariableValue(name);
        String type = v instanceof Boolean ? 'Boolean' : v instanceof Decimal ? 'Decimal ' + ((Decimal) v).scale() : v instanceof Date ? 'Date' : v instanceof Datetime ? 'Datetime' : v instanceof String ? 'String' : 'none';
        return name + ' ' + type + ' ' + v;
    } catch (Exception e) {
        return name + ' ' + e.getTypeName() + ' ' + e.getMessage();
    }
}
try {
    Flow.Interview f = Flow.Interview.createInterview('Sb_Default_Cycle', new Map<String, Object>());
    f.start();
    for (String name : new List<String>{ 'aOne', 'bTwo', 'cSelf' }) {
        System.debug(show(f, name));
    }
} catch (Exception e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
}
