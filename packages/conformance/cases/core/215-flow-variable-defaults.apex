// A flow variable starts with its default: a Boolean, a Number at each scale, a Currency, a Date, a DateTime and a text.
String show(Flow.Interview f, String name) {
    try {
        Object v = f.getVariableValue(name);
        String type = v instanceof Boolean ? 'Boolean' : v instanceof Decimal ? 'Decimal ' + ((Decimal) v).scale() : v instanceof Date ? 'Date' : v instanceof Datetime ? 'Datetime' : v instanceof String ? 'String' : 'none';
        return name + ' ' + type + ' ' + v;
    } catch (Exception e) {
        return name + ' ' + e.getTypeName() + ' ' + e.getMessage();
    }
}
Flow.Interview f = Flow.Interview.createInterview('Sb_Default_Vars', new Map<String, Object>());
f.start();
for (String name : new List<String>{ 'vTrue', 'vFalse', 'vNum0', 'vNum5', 'vNumTrail', 'vNum2', 'vNumNeg', 'vNumWhole', 'vCur', 'vCurWhole', 'vDate', 'vTime', 'vText' }) {
    System.debug(show(f, name));
}
