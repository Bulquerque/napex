// Integer.equals and Long.equals: with each other, with other numbers, through an Object and with null.
Integer i = 5;
Long l = 5;
Decimal d = 5;
Double x = 5;
Integer none;
Object held = 5;
Object heldLong = 5L;
System.debug('integer ' + i.equals(5) + ' ' + i.equals(6) + ' ' + i.equals(i));
System.debug('integer null ' + i.equals(null) + ' ' + i.equals(none));
System.debug('integer object ' + i.equals(held) + ' ' + i.equals(heldLong));
System.debug('integer number ' + i.equals(l) + ' ' + i.equals(d) + ' ' + i.equals(x));
System.debug('integer text ' + i.equals('5'));
System.debug('long ' + l.equals(5L) + ' ' + l.equals(6L) + ' ' + l.equals(null));
System.debug('long number ' + l.equals(i) + ' ' + l.equals(d) + ' ' + l.equals(x));
System.debug('long object ' + l.equals(held) + ' ' + l.equals(heldLong) + ' ' + l.equals('5'));
System.debug('object ' + held.equals(5) + ' ' + held.equals(5L) + ' ' + heldLong.equals(5) + ' ' + heldLong.equals(5L));
System.debug('decimal ' + d.equals(5) + ' ' + d.equals(5L) + ' ' + x.equals(5) + ' ' + x.equals(5L));
try {
    System.debug(none.equals(5));
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
