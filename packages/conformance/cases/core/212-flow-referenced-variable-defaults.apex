// A default that names one resource: declared before or after it, through several hops, of a constant, a formula or a template, into a smaller scale, and of an input given, not given and given as null.
String show(Flow.Interview f, String name) {
    try {
        Object v = f.getVariableValue(name);
        String type = v instanceof Boolean ? 'Boolean' : v instanceof Decimal ? 'Decimal ' + ((Decimal) v).scale() : v instanceof Date ? 'Date' : v instanceof Datetime ? 'Datetime' : v instanceof String ? 'String' : 'none';
        return name + ' ' + type + ' ' + v;
    } catch (Exception e) {
        return name + ' ' + e.getTypeName() + ' ' + e.getMessage();
    }
}
void run(String label, Map<String, Object> inputs, List<String> names) {
    Flow.Interview f = Flow.Interview.createInterview('Sb_Default_Refs', inputs);
    try {
        f.start();
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName() + ' ' + e.getMessage());
        return;
    }
    for (String name : names) {
        System.debug(label + ' ' + show(f, name));
    }
}
run('not given', new Map<String, Object>(), new List<String>{ 'aWhole', 'bRef', 'cHop', 'dHop', 'eHop', 'fIn', 'gIn', 'hWord', 'kText', 'lCase', 'mNone', 'nTwice', 'oTail', 'pDate', 'qTime', 'rCur', 'sNum', 'tHalf', 'uHalf', 'uOdd', 'uNeg', 'vIn', 'wIn' });
run('given', new Map<String, Object>{ 'vIn' => 'given', 'wIn' => 7 }, new List<String>{ 'fIn', 'gIn', 'vIn', 'wIn' });
run('null', new Map<String, Object>{ 'vIn' => null, 'wIn' => null }, new List<String>{ 'fIn', 'gIn', 'vIn', 'wIn' });
