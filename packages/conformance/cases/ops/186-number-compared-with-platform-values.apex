// == and != between a number and a platform value held as Object, in both orders
enum Colour { RED }

void compare(String label, Object a, Object b) {
    try {
        System.debug(label + ' == ' + (a == b) + ' != ' + (a != b));
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName() + ': ' + e.getMessage());
    }
}

List<String> names = new List<String>{ 'List', 'Set', 'Map', 'SObject', 'Date', 'Datetime', 'Time', 'enum', 'Blob', 'Exception', 'Type', 'SelectOption', 'HttpRequest', 'Version' };
List<Object> objects = new List<Object>{
    new List<Integer>{ 1 }, new Set<Integer>{ 1 }, new Map<Integer, Integer>{ 1 => 1 }, new Account(Name = 'a'),
    Date.newInstance(2026, 1, 2), Datetime.newInstanceGmt(2026, 1, 2), Time.newInstance(0, 0, 0, 1), Colour.RED, Blob.valueOf('1'),
    new IllegalArgumentException('1'), Integer.class, new SelectOption('1', '1'), new HttpRequest(), new Version(1, 0)
};
for (Integer i = 0; i < objects.size(); i++) {
    for (Object n : new List<Object>{ 1, 0L, Double.valueOf('1'), 1.0 }) {
        compare('number ' + n + ', ' + names[i] + ':', n, objects[i]);
        compare(names[i] + ', number ' + n + ':', objects[i], n);
    }
}
