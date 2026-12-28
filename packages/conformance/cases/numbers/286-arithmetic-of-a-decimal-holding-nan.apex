// Arithmetic, comparisons, copies and other holders of a Decimal that holds NaN.
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('less');
try { System.debug('less ' + '' + (d < 1)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('equal');
try { System.debug('equal ' + '' + (d == 1)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('self');
try { System.debug('self ' + '' + (d == d)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('toInteger');
try { System.debug('toInteger ' + '' + (Integer) d); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('systemEquals');
try { System.debug('systemEquals ' + '' + System.equals(d, d) + ' ' + System.hashCode(d)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('copy');
try { System.debug('copy ' + '' + new List<Decimal>{ d }.contains(d)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('sort');
try { List<Decimal> l = new List<Decimal>{ 2, d, 1 }; l.sort(); System.debug('sort ' + l); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('valueOfDecimal');
try { System.debug('valueOfDecimal ' + '' + Decimal.valueOf('1').equals(d)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('assignDouble');
try { Double x = d; System.debug('assignDouble ' + x); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
