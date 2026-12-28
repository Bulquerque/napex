// Math.sqrt of a negative number and of negative zero, through the Double and the Decimal argument.
for (Double x : new List<Double>{ -4, -0.5, Double.valueOf('-0.0'), 0 }) {
    try { System.debug('double ' + Math.sqrt(x)); } catch (Exception e) { System.debug('double ' + e.getTypeName() + ': ' + e.getMessage()); }
}
for (Decimal x : new List<Decimal>{ -4, -4.50, -0.0, -100000000 }) {
    try { System.debug('decimal ' + Math.sqrt(x)); } catch (Exception e) { System.debug('decimal ' + e.getTypeName() + ': ' + e.getMessage()); }
}
try { System.debug('integer ' + Math.sqrt(-4)); } catch (Exception e) { System.debug('integer ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Decimal x : new List<Decimal>{ 0, 1, 2, 4.00, 0.25, 0.1, 10, 100000000000000000000.0, 0.000000000001 }) {
    Decimal root = Math.sqrt(x);
    System.debug('root ' + root + ' ' + root.scale());
}
Decimal nothing;
try { System.debug(Math.sqrt(nothing)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
Object o = Double.valueOf('NaN');
for (Decimal x : new List<Decimal>{ (Decimal) o }) {
    try { System.debug('nan ' + Math.sqrt(x)); } catch (Exception e) { System.debug('nan ' + e.getTypeName() + ': ' + e.getMessage()); }
}
