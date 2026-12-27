// Arithmetic on the Decimals a large exponent makes, either way from zero.
for (Integer n : new List<Integer>{ 30, 33, 34, 40, 100 }) {
  Decimal big = Decimal.valueOf('1E' + n);
  Decimal tiny = Decimal.valueOf('1E-' + n);
  System.debug(n + ' add ' + (big + 1) + ' | ' + (tiny + 1));
  System.debug(n + ' times ' + (big * big) + ' | ' + (tiny * tiny) + ' | ' + (big * tiny));
  System.debug(n + ' compare ' + (big > 1) + ' ' + (big == tiny) + ' ' + big.doubleValue() + ' ' + tiny.doubleValue());
  System.debug(n + ' divide ' + (1 / big));
  System.debug(n + ' divide ' + (big / 3));
  System.debug(n + ' scale ' + tiny.setScale(2) + ' ' + big.setScale(2));
  System.debug(n + ' whole ' + big.intValue() + ' ' + big.longValue() + ' ' + big.round());
}
