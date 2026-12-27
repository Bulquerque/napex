// Exponents that give a large scale, a large negative scale, and ones past what a Decimal holds.
for (String text : new List<String>{
  '1E32', '1E33', '1E-32', '1E-33', '1E-34', '1E38', '1E39', '1E-38', '1E-39', '1E100', '1E-100', '1E1000', '1E-1000',
  '1E32767', '1E32768', '1E-32767', '1E-32768', '1E100000', '1E-100000',
  '1E999999999', '1E2147483647', '1E-2147483647', '1E2147483648', '1E-2147483648', '1E-2147483649', '1E9999999999', '1E99999999999999999999',
  '1E00000000000000000002', '0E2147483647', '0E2147483648', '0E99999', '1.5E2147483647', '1.5E-2147483647', '10E2147483647',
  '1E2147483649', '1.5E2147483649', '1.5E2147483650', '10E2147483648', '10E2147483649', '1.5E-2147483646', '1E-0000000000000000002', '0.1E-2147483647', '1E4294967297'
}) {
  try {
    Decimal d = Decimal.valueOf(text);
    System.debug(text + ' => scale ' + d.scale() + ' precision ' + d.precision());
    String shown = String.valueOf(d);
    System.debug(text + ' => valueOf ' + shown.left(60) + ' length ' + shown.length());
  } catch (Exception e) {
    System.debug(text + ' => ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
for (String text : new List<String>{ '1E33', '1E-33', '1E39', '1E100', '1E-100', '1E1000', '1E-1000' }) {
  try {
    String plain = Decimal.valueOf(text).toPlainString();
    System.debug(text + ' plain ' + plain.left(60) + ' length ' + plain.length());
  } catch (Exception e) {
    System.debug(text + ' plain ' + e.getTypeName() + ': ' + e.getMessage());
  }
  try {
    String formatted = Decimal.valueOf(text).format();
    System.debug(text + ' format ' + formatted.left(60) + ' length ' + formatted.length());
  } catch (Exception e) {
    System.debug(text + ' format ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
