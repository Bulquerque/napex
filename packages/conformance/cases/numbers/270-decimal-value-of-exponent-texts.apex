// What Decimal.valueOf makes of a text with an exponent: the value, its scale and precision, and how each way of writing it shows it.
for (String text : new List<String>{
  '1E2', '1e2', '1E+2', '1e+2', '1E-2', '1e-2', '1E0', '1E+0', '1E-0', '-1E2', '+1E2', '-1.5e-3', '+1.5E+3',
  '0E0', '0E5', '0E-5', '-0E2', '0.00E3', '0.00E1', '0.0E-3', '000E2',
  '1.5E3', '1.5E1', '1.50E1', '1.50E3', '1.5E0', '1.23456E2', '1.23456E-2', '.5E2', '5.E2', '100E-2', '1200E2', '10E-1', '-2.50E1',
  '007E2', '1E007', '1E+002', '0001.5000E2', '1E-6', '1E-7', '1.0E-7', '-12E-10', '1E10', '1E20', '123456789E3', '1234567.891E1',
  '12345678901234567890E2', '0.000000000000000000001E21', '9.999999999999999999999999999999999E33'
}) {
  try {
    Decimal d = Decimal.valueOf(text);
    System.debug(text + ' => ' + d + ' | scale ' + d.scale() + ' precision ' + d.precision() + ' valueOf ' + String.valueOf(d) + ' plain ' + d.toPlainString() + ' format ' + d.format());
  } catch (Exception e) {
    System.debug(text + ' => ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
