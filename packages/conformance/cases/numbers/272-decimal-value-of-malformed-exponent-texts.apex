// Texts Decimal.valueOf turns down, or may: a broken exponent, spaces, other number spellings.
for (String text : new List<String>{
  '1E', '1e', 'E2', 'e2', '1E2.5', '1E2.', '1E.5', '1E+', '1E-', ' 1E2', '1E2 ', ' 1E2 ', '1 E2', '1E 2', '1E\t2', '1E2\n', '\t1E2',
  '1E++2', '1E+-2', '1EE2', '1E2E2', '.E2', '+E2', '-E2', '.', '+', '-', '', ' ', '1.2.3E1', '--1E2', '+-1E2',
  '1E2f', '1E2d', '1E2L', '0x1E2', '1,000E2', '1_000E2', 'NaN', 'Infinity', '1P2', ' 1', '1 ', '1d', '١E2', '1E٢', '١٢', '１E2',
  '१२E१', '๑๒', '১২', '१.५', '-٠.٥٠', '𝟏', '²', '1E²', 'Ⅻ', '−1', '１．５', '＋1', '１Ｅ2', '1E＋2'
}) {
  try {
    Decimal d = Decimal.valueOf(text);
    System.debug('[' + text + '] => ' + d + ' scale ' + d.scale() + ' precision ' + d.precision());
  } catch (Exception e) {
    System.debug('[' + text + '] => ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
