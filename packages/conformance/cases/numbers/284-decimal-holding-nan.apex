// A Decimal variable that holds NaN, from an Object cast: what reads it. An uncatchable exception ends only its own transaction.
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('valueOf');
try { System.debug('valueOf ' + String.valueOf(d)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('concat');
try { System.debug('concat ' + '' + d); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('debug');
try { System.debug(d); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('object');
try { System.debug('object ' + String.valueOf((Object) d)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('json');
try { System.debug('json ' + JSON.serialize(d)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('list');
try { System.debug('list ' + String.valueOf(new List<Decimal>{ d })); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('format');
try { System.debug('format ' + d.format()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('plain');
try { System.debug('plain ' + d.toPlainString()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('scale');
try { System.debug('scale ' + '' + d.scale()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('precision');
try { System.debug('precision ' + '' + d.precision()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('intValue');
try { System.debug('intValue ' + '' + d.intValue()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('longValue');
try { System.debug('longValue ' + '' + d.longValue()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('doubleValue');
try { System.debug('doubleValue ' + '' + d.doubleValue()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('setScale');
try { System.debug('setScale ' + '' + d.setScale(2).scale()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('round');
try { System.debug('round ' + '' + d.round()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('abs');
try { System.debug('abs ' + '' + d.abs().scale()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('strip');
try { System.debug('strip ' + '' + d.stripTrailingZeros().scale()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('divide');
try { System.debug('divide ' + '' + d.divide(2, 2)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('dividedInto');
try { System.debug('dividedInto ' + '' + Decimal.valueOf('1').divide(d, 2)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('pow');
try { System.debug('pow ' + '' + d.pow(2).scale()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('hashCode');
try { System.debug('hashCode ' + '' + d.hashCode()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('equals');
try { System.debug('equals ' + '' + d.equals(d)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('isNull');
try { System.debug('isNull ' + '' + (d == null)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('instanceofDouble');
try { System.debug('instanceofDouble ' + '' + ((Object) d instanceof Double)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('instanceofDecimal');
try { System.debug('instanceofDecimal ' + '' + ((Object) d instanceof Decimal)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('toDouble');
try { System.debug('toDouble ' + '' + (Double) d); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('mathAbs');
try { System.debug('mathAbs ' + '' + Math.abs(d).scale()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('set');
try { System.debug('set ' + '' + new Set<Decimal>{ d }.size()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('castValueOf');
try { System.debug('castValueOf ' + String.valueOf((Decimal) o)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('castConcat');
try { System.debug('castConcat ' + '' + (Decimal) o); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('castScale');
try { System.debug('castScale ' + '' + ((Decimal) o).scale()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('castList');
try { System.debug('castList ' + String.valueOf(new List<Decimal>{ (Decimal) o })); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('castJson');
try { System.debug('castJson ' + JSON.serialize((Decimal) o)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
System.debug('castDebug');
System.debug((Decimal) o);
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('add');
try { System.debug('add ' + '' + (d + 1)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
Object o = Double.valueOf('NaN');
Decimal d = (Decimal) o;
System.debug('negate');
try { System.debug('negate ' + '' + (-d)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
