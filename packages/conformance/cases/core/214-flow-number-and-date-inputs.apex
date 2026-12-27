// The number and the date a flow hands back for what it was given: an Integer, a Long, a Double, a Decimal with trailing zeros, a Date.
void run(String name, Object given) {
    Flow.Interview f = Flow.Interview.createInterview('Sb_Default_Inputs', new Map<String, Object>{ name => given });
    f.start();
    Object v = f.getVariableValue(name);
    String scale = v instanceof Decimal ? ' scale ' + ((Decimal) v).scale() : '';
    System.debug(name + ' ' + given + ' -> ' + v + scale + ' ' + (v instanceof Integer) + ' ' + (v instanceof Date) + ' ' + (v instanceof Datetime));
}
run('vNum2', 9);
run('vNum2', Double.valueOf('2.5'));
run('vNum2', Decimal.valueOf('2.500'));
run('vNum2', Decimal.valueOf('100'));
run('vNum0', 2.5);
run('vNum2', 10000000);
run('vNum2', 100000000);
run('vNum2', Decimal.valueOf('12345678.50'));
run('vNum2', 5L);
run('vNum2', 100L);
run('vNum2', -100);
run('vDate', Date.newInstance(2020, 1, 2));
run('vTime', Datetime.newInstanceGmt(2020, 1, 2, 3, 4, 5));
Flow.Interview f = Flow.Interview.createInterview('Sb_Default_Vars', new Map<String, Object>());
f.start();
Datetime d = (Datetime) f.getVariableValue('vDate');
System.debug(d.formatGmt('yyyy-MM-dd HH:mm:ss'));
System.debug(d);
