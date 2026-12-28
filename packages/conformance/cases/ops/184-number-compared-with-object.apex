// == and != between a number and an object held as Object, in both orders
class Plain { }
class Yes { public Boolean equals(Object o) { System.debug('asked Yes: ' + o); return true; } }
class No { public Boolean equals(Object o) { System.debug('asked No: ' + o); return false; } }
class Nothing { public Boolean equals(Object o) { System.debug('asked Nothing: ' + o); return null; } }
class Base { public Boolean equals(Object o) { System.debug('asked Base: ' + o); return true; } }
class Child extends Base { }
class OnlyInteger { public Boolean equals(Integer o) { System.debug('asked OnlyInteger: ' + o); return true; } }
class Throwing { public Boolean equals(Object o) { throw new IllegalArgumentException('equals of ' + o); } }

void compare(String label, Object a, Object b) {
    try {
        System.debug(label + ' == ' + (a == b));
    } catch (Exception e) {
        System.debug(label + ' == ' + e.getTypeName() + ': ' + e.getMessage());
    }
    try {
        System.debug(label + ' != ' + (a != b));
    } catch (Exception e) {
        System.debug(label + ' != ' + e.getTypeName() + ': ' + e.getMessage());
    }
}

List<Object> numbers = new List<Object>{ 1, 2L, Double.valueOf('1.5'), 1.50, 0, null };
List<String> names = new List<String>{ 'Plain', 'Yes', 'No', 'Nothing', 'Child', 'OnlyInteger', 'Throwing', 'null' };
List<Object> objects = new List<Object>{ new Plain(), new Yes(), new No(), new Nothing(), new Child(), new OnlyInteger(), new Throwing(), null };
for (Integer i = 0; i < objects.size(); i++) {
    for (Object n : numbers) {
        compare('number ' + n + ', ' + names[i] + ':', n, objects[i]);
        compare(names[i] + ', number ' + n + ':', objects[i], n);
    }
}
for (Object other : new List<Object>{ 'a', true }) {
    compare(other + ', Yes:', other, new Yes());
    compare('Yes, ' + other + ':', new Yes(), other);
}
