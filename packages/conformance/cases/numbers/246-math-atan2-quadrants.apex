// Math.atan2 in each quadrant and on each axis, for Doubles and for Decimals.
List<Double> doubles = new List<Double>{ 0.0d, 1.0d, -1.0d, 2.5d, -0.3d };
for (Double a : doubles) for (Double b : doubles) System.debug('Double ' + a + ' ' + b + ' ' + Math.atan2(a, b));
List<Decimal> decimals = new List<Decimal>{ 0, 1, -1, 2.50, -0.3 };
for (Decimal a : decimals) for (Decimal b : decimals) System.debug('Decimal ' + a + ' ' + b + ' ' + Math.atan2(a, b));
Object mixed = Math.atan2(1.0, 2);
System.debug(mixed + ' ' + (mixed instanceof Double) + ' ' + (mixed instanceof Decimal));
Object ofDecimal = Math.atan2(1.0, 2.0);
System.debug(ofDecimal + ' ' + (ofDecimal instanceof Double) + ' ' + (ofDecimal instanceof Decimal));
