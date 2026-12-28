// A Double read from NaN or Infinity: comparisons, sets and map keys, casts and the number methods.
Double nan = Double.valueOf('NaN');
Double same = Double.valueOf('NaN');
Double inf = Double.valueOf('Infinity');
System.debug('== ' + (nan == nan) + ' ' + (nan == same) + ' ' + (nan != nan) + ' ' + (inf == inf));
System.debug('order ' + (nan < 1) + ' ' + (nan > 1) + ' ' + (nan <= nan) + ' ' + (nan >= nan) + ' ' + (inf > 1) + ' ' + (-inf < 1));
System.debug('equals ' + nan.equals(same) + ' ' + System.equals(nan, same) + ' ' + inf.equals(inf) + ' ' + System.equals(nan, 3));
System.debug('arithmetic ' + (nan + 1) + ' ' + (inf - inf) + ' ' + (inf * -1) + ' ' + (1 / inf));
Set<Double> numbers = new Set<Double>{ nan, 3, inf, same };
System.debug('set ' + numbers.size() + ' ' + numbers.contains(same) + ' ' + numbers.contains(3) + ' ' + numbers.contains(inf));
for (Double n : numbers) System.debug('element ' + n);
Object boxed = numbers;
System.debug('instanceof ' + (boxed instanceof Set<Double>) + ' ' + (boxed instanceof Set<Decimal>));
Map<Double, String> keyed = new Map<Double, String>{ nan => 'nan', inf => 'inf' };
System.debug('map ' + keyed.get(same) + ' ' + keyed.get(Double.valueOf('Infinity')) + ' ' + keyed.containsKey(3));
List<Double> listed = new List<Double>{ 1, nan };
System.debug('list ' + listed.contains(same) + ' ' + listed.indexOf(same));
List<Double> sorted = new List<Double>{ inf, nan, 1, -inf };
try { sorted.sort(); System.debug('sorted ' + sorted); } catch (Exception e) { System.debug('sorted ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Object o : new List<Object>{ nan, inf, -inf }) {
    try { System.debug('cast ' + (Decimal) o); } catch (Exception e) { System.debug('cast ' + e.getTypeName() + ': ' + e.getMessage()); }
    Double back = (Double) o;
    System.debug('double ' + back + ' ' + String.valueOf(back));
}
try { Decimal d = nan; System.debug('assign ' + d); } catch (Exception e) { System.debug('assign ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Double x : new List<Double>{ nan, inf, -inf }) {
    try { System.debug('valueOf ' + Decimal.valueOf(x)); } catch (Exception e) { System.debug('valueOf ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { System.debug('intValue ' + x.intValue()); } catch (Exception e) { System.debug('intValue ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { System.debug('longValue ' + x.longValue()); } catch (Exception e) { System.debug('longValue ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { System.debug('format ' + x.format()); } catch (Exception e) { System.debug('format ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { System.debug('round ' + Math.round(x)); } catch (Exception e) { System.debug('round ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { System.debug('Integer ' + Integer.valueOf(x)); } catch (Exception e) { System.debug('Integer ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { System.debug('Long ' + Long.valueOf(String.valueOf(x))); } catch (Exception e) { System.debug('Long ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { System.debug('json ' + JSON.serialize(x)); } catch (Exception e) { System.debug('json ' + e.getTypeName() + ': ' + e.getMessage()); }
}
Double huge = Double.valueOf('1e20');
System.debug('huge ' + huge.intValue() + ' ' + huge.longValue() + ' ' + (-huge).intValue() + ' ' + (-huge).longValue());
