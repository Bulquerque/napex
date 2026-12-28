// == and != between a variable of a number type and an object held as Object
class Plain { }
class Yes { public Boolean equals(Object o) { System.debug('asked Yes: ' + o); return true; } }

Integer i = 1;
Long l = 2L;
Double d = 1.5;
Decimal m = 1.50;
for (Object o : new List<Object>{ new Plain(), new Yes() }) {
    System.debug('Integer ' + (i == o) + ' ' + (i != o) + ' ' + (o == i) + ' ' + (o != i));
    System.debug('Long ' + (l == o) + ' ' + (l != o) + ' ' + (o == l) + ' ' + (o != l));
    System.debug('Double ' + (d == o) + ' ' + (d != o) + ' ' + (o == d) + ' ' + (o != d));
    System.debug('Decimal ' + (m == o) + ' ' + (m != o) + ' ' + (o == m) + ' ' + (o != m));
    System.debug('literal ' + (1 == o) + ' ' + (1 != o) + ' ' + (o == 1) + ' ' + (o != 1));
}
