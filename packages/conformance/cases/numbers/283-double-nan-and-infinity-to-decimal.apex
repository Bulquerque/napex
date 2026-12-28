// Where a Double that is NaN or infinite meets Decimal: casts, assignment, operators, parameters and SObject fields.
Double nan = Double.valueOf('NaN');
Double inf = Double.valueOf('Infinity');
Decimal one = 1.5;
for (Object o : new List<Object>{ nan, inf, -inf }) {
    Decimal d;
    try { d = (Decimal) o; System.debug('cast kept'); } catch (Exception e) { System.debug('cast ' + e.getTypeName() + ': ' + e.getMessage()); }
}
for (Double x : new List<Double>{ nan, inf }) {
    try { System.debug('plus ' + (x + one)); } catch (Exception e) { System.debug('plus ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { System.debug('equal ' + (x == one)); } catch (Exception e) { System.debug('equal ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { System.debug('less ' + (x < one)); } catch (Exception e) { System.debug('less ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { Decimal d = x; System.debug('assign ' + d); } catch (Exception e) { System.debug('assign ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { System.debug('parameter ' + Math.abs(one) + ' ' + Math.floor(x)); } catch (Exception e) { System.debug('parameter ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { Opportunity o = new Opportunity(); o.Amount = x; System.debug('field ' + o.Amount); } catch (Exception e) { System.debug('field ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { Opportunity o = new Opportunity(); o.put('Amount', x); System.debug('put ' + o.get('Amount')); } catch (Exception e) { System.debug('put ' + e.getTypeName() + ': ' + e.getMessage()); }
}
try { Decimal d = (Decimal) nan; System.debug('cast of a Double kept'); } catch (Exception e) { System.debug('cast of a Double ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Double x : new List<Double>{ nan, inf, -inf }) {
    try { System.debug('sqrt ' + Math.sqrt(x)); } catch (Exception e) { System.debug('sqrt ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { System.debug('pow ' + Math.pow(x, 2) + ' ' + Math.pow(2, x)); } catch (Exception e) { System.debug('pow ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { System.debug('rint ' + Math.rint(x)); } catch (Exception e) { System.debug('rint ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { System.debug('max ' + Math.max(x, 1.0d) + ' ' + Math.min(1.0d, x)); } catch (Exception e) { System.debug('max ' + e.getTypeName() + ': ' + e.getMessage()); }
}
