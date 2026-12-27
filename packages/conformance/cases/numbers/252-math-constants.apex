// Math.PI and Math.E: the value, the type, and a calculation with each.
System.debug(Math.PI);
System.debug(Math.E);
System.debug(String.valueOf(Math.PI) + ' ' + String.valueOf(Math.E));
System.debug(System.Math.PI + ' ' + math.pi + ' ' + MATH.e);
Object pi = Math.PI;
System.debug((pi instanceof Double) + ' ' + (pi instanceof Decimal));
Object e = Math.E;
System.debug((e instanceof Double) + ' ' + (e instanceof Decimal));
System.debug(Math.PI * 2);
System.debug(2 * Math.PI * 1.5);
System.debug(Math.PI / 180);
Decimal d = Math.PI;
System.debug(d + ' ' + d.scale());
System.debug(Decimal.valueOf(Math.E).setScale(4));
System.debug(Math.PI.intValue());
System.debug(Math.PI == 3.141592653589793);
System.debug(Math.PI == 3.141592653589793d);
