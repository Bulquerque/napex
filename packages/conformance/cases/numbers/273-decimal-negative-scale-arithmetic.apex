// Arithmetic, comparison and equality on a Decimal with a negative scale.
Decimal a = Decimal.valueOf('1E2');
Decimal b = Decimal.valueOf('1.5E3');
Decimal hundred = Decimal.valueOf('100');
Decimal zero = Decimal.valueOf('0E5');
List<Decimal> results = new List<Decimal>{
  a + 1, a + a, a - a, a - hundred, a + b, a * a, a * b, a * 1.5, a * 0, -a, a / 3, a / a, b / a, a / 0.5, 1 / a, zero / a,
  a.divide(3, 2), a.divide(b, 4), b.divide(a, 0), a.setScale(0), a.setScale(2), a.setScale(-1), a.setScale(-3), b.setScale(-3, RoundingMode.DOWN),
  a.stripTrailingZeros(), hundred.stripTrailingZeros(), zero.stripTrailingZeros(), a.abs(), b.pow(2), a.pow(0), zero + 1, zero + a,
  Math.abs(a), Math.max(a, hundred), Math.max(hundred, a), Math.min(a, b), Math.floor(b), Math.ceil(b), a + 0.50, a + Decimal.valueOf('1E-2')
};
for (Decimal d : results) {
  System.debug(d + ' | scale ' + d.scale() + ' precision ' + d.precision() + ' plain ' + d.toPlainString());
}
System.debug('== ' + (a == 100) + ' ' + (a == hundred) + ' ' + (hundred == a) + ' != ' + (a != hundred));
System.debug('equals ' + a.equals(100) + ' ' + a.equals(hundred) + ' ' + hundred.equals(a) + ' hash ' + (a.hashCode() == hundred.hashCode()));
System.debug('hashCode ' + a.hashCode() + ' ' + b.hashCode() + ' ' + zero.hashCode());
System.debug('order ' + (a < b) + ' ' + (a <= hundred) + ' ' + (a >= hundred) + ' ' + (a > hundred));
System.debug('set ' + new Set<Decimal>{ a }.contains(hundred) + ' ' + new List<Decimal>{ a }.contains(hundred) + ' ' + new Map<Decimal, String>{ hundred => 'x' }.get(a));
Object o = a;
Object p = hundred;
System.debug('objects ' + (o == p) + ' ' + o.equals(p) + ' ' + o);
List<Decimal> sorted = new List<Decimal>{ b, a, zero };
sorted.sort();
System.debug(sorted);
System.debug('round ' + a.round() + ' ' + b.round(RoundingMode.UP) + ' ' + a.intValue() + ' ' + a.longValue() + ' ' + a.doubleValue() + ' ' + Math.round(a) + ' ' + Math.roundToLong(a));
Integer i = (Integer) a.intValue();
Double x = a;
System.debug('casts ' + i + ' ' + x + ' ' + Integer.valueOf(a) + ' ' + Double.valueOf(a));
System.debug('text ' + a + ' ' + String.valueOf(b) + ' ' + Decimal.valueOf(String.valueOf(b)).scale() + ' ' + JSON.serialize(a) + ' ' + JSON.serialize(new List<Object>{ b, zero }));
System.debug('join ' + String.join(new List<Decimal>{ a, b }, ';'));
Account acc = new Account(AnnualRevenue = b);
System.debug('field ' + acc.AnnualRevenue + ' ' + acc);
try {
  System.assertEquals(hundred, a);
  System.debug('assertEquals passes');
} catch (Exception e) {
  System.debug(e.getMessage());
}
