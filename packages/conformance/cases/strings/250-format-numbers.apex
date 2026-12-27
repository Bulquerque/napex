// String.format of numbers, Booleans and null, next to what String.valueOf writes.
void show(String label, Object o) {
    try {
        System.debug(label + ' [' + String.format('{0}', new List<Object>{ o }) + '] [' + String.valueOf(o) + ']');
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
show('integer 0', 0);
show('integer 5', 5);
show('integer 999', 999);
show('integer 1000', 1000);
show('integer 1234567', 1234567);
show('integer -5', -5);
show('integer -1000', -1000);
show('integer max', 2147483647);
show('long 5', 5L);
show('long 1000', 1000L);
show('long big', 9007199254740993L);
show('long min', -9223372036854775807L);
show('decimal 3.14159', 3.14159);
show('decimal 1.50', 1.50);
show('decimal 0.1000', 0.1000);
show('decimal 1000.00', 1000.00);
show('decimal 5.0', 5.0);
show('decimal 0.00', 0.00);
show('decimal 0.0005', 0.0005);
show('decimal 0.0015', 0.0015);
show('decimal -0.0005', -0.0005);
show('decimal -0.0001', -0.0001);
show('decimal -1234567.8905', -1234567.8905);
show('decimal huge', Decimal.valueOf('12345678901234567890.12345'));
show('decimal scale -2', Decimal.valueOf('1234567').setScale(-2));
show('decimal scale -3 small', Decimal.valueOf('1000').setScale(-3));
show('decimal stripped', Decimal.valueOf('100000').stripTrailingZeros());
show('double 1.5', 1.5d);
show('double 5', 5.0d);
show('double 1000', 1000.0d);
show('double third', 100.0d / 3);
show('double negative', -1234567.8905d);
show('double 1e15', Double.valueOf('1000000000000000'));
show('double 1e20', Double.valueOf('100000000000000000000'));
show('double large', Double.valueOf('123456789012345678'));
show('double tiny', Double.valueOf('0.00001'));
show('double -0', -0.0d);
show('double infinity', Math.exp(1000));
show('double -infinity', -Math.exp(1000));
show('double nan', Math.exp(1000) - Math.exp(1000));
show('boolean true', true);
show('boolean false', false);
show('null', null);
System.debug('mixed [' + String.format('{0} of {1} ({2}%)', new List<Object>{ 1500, 2000L, 75.00 }) + ']');
System.debug('integer list [' + String.format('{0} {1}', new List<Integer>{ 1000, 2000 }) + ']');
System.debug('decimal list [' + String.format('{0}', new List<Decimal>{ 1000.5 }) + ']');
System.debug('twice [' + String.format('{0} {0} \'{0}\' \'\'{0}\'\'', new List<Object>{ 4321 }) + ']');
