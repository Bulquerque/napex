// Two variables whose defaults name each other.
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
    Flow.Interview f = Flow.Interview.createInterview('Sb_Default_Loop', new Map<String, Object>());
    f.start();
    System.debug(show(f, 'aOne'));
    System.debug(show(f, 'bTwo'));
} catch (Exception e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
}
