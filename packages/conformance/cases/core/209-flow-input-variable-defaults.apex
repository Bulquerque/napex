// An input variable with a default: not given, given a value and given as null.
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
    try {
        Flow.Interview f = Flow.Interview.createInterview('Sb_Default_Inputs', inputs);
        f.start();
        for (String name : new List<String>{ 'vTrue', 'vFalse', 'vNum0', 'vNum5', 'vNumTrail', 'vNum2', 'vNumNeg', 'vNumWhole', 'vCur', 'vCurWhole', 'vDate', 'vTime', 'vText' }) {
            System.debug(label + ' ' + show(f, name));
        }
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName() + ' ' + e.getMessage());
    }
}
run('not given', new Map<String, Object>());
run('given', new Map<String, Object>{ 'vTrue' => false, 'vFalse' => true, 'vNum0' => 9, 'vNum5' => 2.25, 'vNumTrail' => 8, 'vNum2' => 1.23456, 'vNumNeg' => 0, 'vNumWhole' => 4, 'vCur' => 9.999, 'vCurWhole' => 1, 'vDate' => Date.newInstance(2020, 1, 2), 'vTime' => Datetime.newInstanceGmt(2020, 1, 2, 3, 4, 5), 'vText' => 'given' });
run('null', new Map<String, Object>{ 'vTrue' => null, 'vFalse' => null, 'vNum0' => null, 'vNum5' => null, 'vNumTrail' => null, 'vNum2' => null, 'vNumNeg' => null, 'vNumWhole' => null, 'vCur' => null, 'vCurWhole' => null, 'vDate' => null, 'vTime' => null, 'vText' => null });
