// Sorting and printing a list, set or map that holds a Decimal or Double NaN. An uncatchable exception ends only its own transaction.
Object o = Double.valueOf('NaN');
Decimal nan = (Decimal) o;
{
  List<Decimal> xs = new List<Decimal>{ 3, nan, 1, 2 };
  try {
    xs.sort();
    System.debug('nan second ' + xs);
  } catch (Exception e) {
    System.debug('nan second ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
// next transaction
Object o = Double.valueOf('NaN');
Decimal nan = (Decimal) o;
{
  List<Decimal> xs = new List<Decimal>{ nan, 3, 1, 2 };
  try {
    xs.sort();
    System.debug('nan first ' + xs);
  } catch (Exception e) {
    System.debug('nan first ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
// next transaction
Object o = Double.valueOf('NaN');
Decimal nan = (Decimal) o;
{
  List<Decimal> xs = new List<Decimal>{ 3, 1, 2, nan };
  try {
    xs.sort();
    System.debug('nan last ' + xs);
  } catch (Exception e) {
    System.debug('nan last ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
// next transaction
Object o = Double.valueOf('NaN');
Decimal nan = (Decimal) o;
{
  List<Decimal> xs = new List<Decimal>{ 3, 1, nan, 2 };
  try {
    xs.sort();
    System.debug('nan third ' + xs);
  } catch (Exception e) {
    System.debug('nan third ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
// next transaction
Object o = Double.valueOf('NaN');
Decimal nan = (Decimal) o;
{
  List<Decimal> xs = new List<Decimal>{ 1, 2, 3, nan };
  try {
    xs.sort();
    System.debug('nan after sorted ' + xs);
  } catch (Exception e) {
    System.debug('nan after sorted ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
// next transaction
Object o = Double.valueOf('NaN');
Decimal nan = (Decimal) o;
{
  List<Decimal> xs = new List<Decimal>{ nan, 1, 2, 3 };
  try {
    xs.sort();
    System.debug('nan before sorted ' + xs);
  } catch (Exception e) {
    System.debug('nan before sorted ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
// next transaction
Object o = Double.valueOf('NaN');
Decimal nan = (Decimal) o;
{
  List<Decimal> xs = new List<Decimal>{ 5, 4, nan, 3, 2, 1 };
  try {
    xs.sort();
    System.debug('nan between descending ' + xs);
  } catch (Exception e) {
    System.debug('nan between descending ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
// next transaction
Object o = Double.valueOf('NaN');
Decimal nan = (Decimal) o;
{
  List<Decimal> xs = new List<Decimal>{ 1, nan };
  try {
    xs.sort();
    System.debug('pair ascending ' + xs);
  } catch (Exception e) {
    System.debug('pair ascending ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
// next transaction
Object o = Double.valueOf('NaN');
Decimal nan = (Decimal) o;
{
  List<Decimal> xs = new List<Decimal>{ nan, 1 };
  try {
    xs.sort();
    System.debug('pair descending ' + xs);
  } catch (Exception e) {
    System.debug('pair descending ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
// next transaction
Object o = Double.valueOf('NaN');
Decimal nan = (Decimal) o;
{
  List<Decimal> xs = new List<Decimal>{ nan, 2, nan, 1 };
  try {
    xs.sort();
    System.debug('two nans ' + xs);
  } catch (Exception e) {
    System.debug('two nans ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
// next transaction
Object o = Double.valueOf('NaN');
Decimal nan = (Decimal) o;
{
  List<Decimal> xs = new List<Decimal>{ 2, null, nan, 1 };
  try {
    xs.sort();
    System.debug('with null ' + xs);
  } catch (Exception e) {
    System.debug('with null ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
// next transaction
Object o = Double.valueOf('NaN');
Decimal nan = (Decimal) o;
{
  List<Decimal> xs = new List<Decimal>{ 9, 8, 7, 6, 5, nan, 4, 3, 2, 1, 19, 18, 17, 16, 15, 14, 13, 12, 11, 10, 29, 28, 27, 26, 25, 24, 23, 22, 21, 20, 39, 38, 37, 36, 35, 34, 33, 32, 31, 30, 49, 48, 47, 46, 45 };
  try {
    xs.sort();
    System.debug('long ' + xs);
  } catch (Exception e) {
    System.debug('long ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
// next transaction
Object o = Double.valueOf('NaN');
Decimal nan = (Decimal) o;
{
  try {
    System.debug('set ' + new Set<Decimal>{ 3, nan, 1, 2 });
  } catch (Exception e) {
    System.debug('set ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
{
  try {
    System.debug('map ' + new Map<Decimal, Integer>{ 3 => 1, nan => 2, 1 => 3, 2 => 4 });
  } catch (Exception e) {
    System.debug('map ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
// next transaction
{
  Double d = Double.valueOf('NaN');
  List<Double> xs = new List<Double>{ 3, d, 1, 2 };
  xs.sort();
  System.debug('double nan second ' + xs);
  xs = new List<Double>{ d, 3, 1, 2 };
  xs.sort();
  System.debug('double nan first ' + xs);
  xs = new List<Double>{ 3, 1, 2, d };
  xs.sort();
  System.debug('double nan last ' + xs);
  System.debug('double set ' + new Set<Double>{ 3, d, 1, 2 });
}
// next transaction
Object o = Double.valueOf('NaN');
Decimal nan = (Decimal) o;
{
  List<Decimal> xs = new List<Decimal>();
  for (Integer i = 0; i < 49; i++) xs.add(Math.mod(i * 7919, 49));
  xs.add(5, nan);
  xs.sort();
  List<String> out = new List<String>();
  Integer start = 0;
  for (Integer i = 1; i <= xs.size(); i++) {
    Boolean ends = i == xs.size() || xs[i] == null;
    String previous = '' + xs[i - 1];
    String next = ends ? null : '' + xs[i];
    if (!ends && previous != 'NaN' && next != 'NaN' && Integer.valueOf(next) == Integer.valueOf(previous) + 1) continue;
    out.add('' + xs[start] + '..' + previous);
    start = i;
  }
  System.debug('runs of 49 ' + out.size() + ' ' + String.join(out.size() > 60 ? new List<String>{ out[0], out[1], out[2], out[3], out[4], out[5], out[6], out[7], out[8], out[9] } : out, ' '));
}
// next transaction
Object o = Double.valueOf('NaN');
Decimal nan = (Decimal) o;
{
  List<Decimal> xs = new List<Decimal>();
  for (Integer i = 0; i < 200; i++) xs.add(Math.mod(i * 7919, 200));
  xs.add(100, nan);
  xs.sort();
  List<String> out = new List<String>();
  Integer start = 0;
  for (Integer i = 1; i <= xs.size(); i++) {
    Boolean ends = i == xs.size() || xs[i] == null;
    String previous = '' + xs[i - 1];
    String next = ends ? null : '' + xs[i];
    if (!ends && previous != 'NaN' && next != 'NaN' && Integer.valueOf(next) == Integer.valueOf(previous) + 1) continue;
    out.add('' + xs[start] + '..' + previous);
    start = i;
  }
  System.debug('runs of 200 ' + out.size() + ' ' + String.join(out.size() > 60 ? new List<String>{ out[0], out[1], out[2], out[3], out[4], out[5], out[6], out[7], out[8], out[9] } : out, ' '));
}
// next transaction
Object o = Double.valueOf('NaN');
Decimal nan = (Decimal) o;
{
  List<Decimal> xs = new List<Decimal>();
  for (Integer i = 0; i < 1100; i++) xs.add(Math.mod(i * 7919, 1100));
  xs.add(3, nan);
  xs.add(700, nan);
  xs.sort();
  List<String> out = new List<String>();
  Integer start = 0;
  for (Integer i = 1; i <= xs.size(); i++) {
    Boolean ends = i == xs.size() || xs[i] == null;
    String previous = '' + xs[i - 1];
    String next = ends ? null : '' + xs[i];
    if (!ends && previous != 'NaN' && next != 'NaN' && Integer.valueOf(next) == Integer.valueOf(previous) + 1) continue;
    out.add('' + xs[start] + '..' + previous);
    start = i;
  }
  System.debug('runs of 1100 ' + out.size() + ' ' + String.join(out.size() > 60 ? new List<String>{ out[0], out[1], out[2], out[3], out[4], out[5], out[6], out[7], out[8], out[9] } : out, ' '));
}
// next transaction
Object o = Double.valueOf('NaN');
Decimal nan = (Decimal) o;
System.debug('set mixed ' + new Set<Decimal>{ 3, 1, nan, 2 });
System.debug('set descending ' + new Set<Decimal>{ 5, 4, nan, 3, 2, 1 });
System.debug('map mixed ' + new Map<Decimal, Integer>{ 3 => 1, 1 => 2, nan => 3, 2 => 4 });
List<Decimal> xs = new List<Decimal>{ 3, 1, nan, 2 };
xs.sort();
System.debug('contains ' + xs.contains(nan));
