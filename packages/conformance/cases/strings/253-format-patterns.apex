// Malformed patterns, argument indexes out of range, and empty and null argument lists.
void show(String pattern, List<Object> args) {
    try {
        System.debug(pattern + ' [' + String.format(pattern, args) + ']');
    } catch (Exception e) {
        System.debug(pattern + ' ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
for (String pattern : new List<String>{ '{', 'a { b', '{0', '{0} {', '}', '{0}}', '{{0}', '{{0}}', '{}', '{a}', '{ 0}', '{0 }', '{00}', '{01}', '{+0}', '{-0}', '{-1}', '{1.5}', '{0,}', '{0,foo}', '{0,number,}', '{0, number}', '{0,NUMBER}', '{0,date,}', '{0,choice}', '{2147483647}', '{2147483648}', '{1}', '{5} {0}', '{10}', 'a\'{\'b', '\'{\' {0}' }) {
    show(pattern, new List<Object>{ 'X' });
}
show('{0} {1}', new List<Object>());
show('{0}', null);
show('plain', null);
show('{', null);
show('', new List<Object>{ 'X' });
try {
    System.debug('null pattern [' + String.format(null, new List<Object>{ 'X' }) + ']');
} catch (Exception e) {
    System.debug('null pattern ' + e.getTypeName() + ': ' + e.getMessage());
}
