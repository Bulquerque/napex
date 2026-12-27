// Math.round of each number type: the value, the type of the result, ties and the variable it is assigned to.
Integer i = 7;
Long l = 7L;
Decimal d = 2.5;
Double x = 2.5d;
List<Object> results = new List<Object>{ Math.round(i), Math.round(l), Math.round(d), Math.round(x) };
for (Object o : results) {
    System.debug(o + ' ' + (o instanceof Integer) + ' ' + (o instanceof Long) + ' ' + (o instanceof Decimal) + ' ' + (o instanceof Double));
}
for (Double v : new List<Double>{ 0.5, 1.5, 2.5, 3.5, -0.5, -1.5, -2.5, -3.5, 2.4, 2.6, -2.4, -2.6, 0.0, -0.4, 0.49999999999999994, 4503599.5 }) {
    System.debug(v + ' ' + Math.round(v));
}
for (Decimal v : new List<Decimal>{ 0.5, 1.5, 2.5, 3.5, -0.5, -1.5, -2.5, -3.5, 2.4, 2.6 }) {
    System.debug(v + ' ' + Math.round(v));
}
Integer assigned = Math.round(Math.floor(1.5d * 3)) + 0;
Object held = assigned;
System.debug(held + ' ' + (held instanceof Integer) + ' ' + (held instanceof Long));
Integer plain = Math.round(x);
held = plain;
System.debug(held + ' ' + (held instanceof Integer) + ' ' + (held instanceof Long));
System.debug('abcdef'.substring(Math.round(x), Math.round(x) + 1));
Object product = Math.round(x) * 2;
System.debug(product + ' ' + (product instanceof Integer) + ' ' + (product instanceof Long));
