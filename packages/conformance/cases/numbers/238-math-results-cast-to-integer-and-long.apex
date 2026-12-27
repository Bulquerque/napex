// The Math methods of a Double, a Decimal, an Integer and a Long, cast to Integer and Long.
Double x = 1.5;
Double negative = -1.5;
Decimal d = 1.5;
Integer i = 7;
Long l = 7L;
System.debug((Integer) Math.floor(x));
System.debug((Integer) Math.floor(negative));
System.debug((Integer) Math.floor(d));
System.debug((Integer) Math.floor(i));
System.debug((Integer) Math.floor(l));
System.debug((Integer) Math.ceil(x));
System.debug((Integer) Math.ceil(negative));
System.debug((Integer) Math.ceil(d));
System.debug((Integer) Math.ceil(i));
System.debug((Integer) Math.round(x));
System.debug((Integer) Math.round(negative));
System.debug((Integer) Math.round(d));
System.debug((Integer) Math.round(i));
System.debug((Integer) Math.round(l));
System.debug((Integer) Math.round(Math.floor(x * 3)));
System.debug((Integer) Math.rint(x));
System.debug((Integer) Math.sqrt(x));
System.debug((Integer) Math.pow(x, 3));
System.debug((Integer) Math.abs(negative));
System.debug((Integer) Math.max(x, 4.7d));
System.debug((Integer) Math.max(x, i));
System.debug((Integer) Math.min(l, i));
System.debug((Long) Math.floor(x));
System.debug((Long) Math.round(x));
System.debug((Long) Math.floor(3000000000.5d));
System.debug((Integer) Math.floor(3000000000.5d));
System.debug((Integer) Math.floor(-3000000000.5d));
System.debug((Integer) Math.floor(3000000000.5));
Object held = (Integer) Math.floor(x);
System.debug(held instanceof Integer);
held = (Long) Math.round(x);
System.debug((held instanceof Integer) + ' ' + (held instanceof Long));
Double none;
try { System.debug((Integer) Math.floor(none)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug((Integer) Math.round(none)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug((Integer) Math.ceil(none)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
