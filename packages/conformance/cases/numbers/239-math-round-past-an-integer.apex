// Math.round of a number no Integer holds, by the type of the argument.
for (Double v : new List<Double>{ 2147483647.0, 2147483647.4, 2147483647.5, 2147483648.0, 3000000000.5, -2147483648.0, -2147483648.5, -2147483649.0, -3000000000.5, 4294967301.0, 10000000000000000000.0d, -10000000000000000000.0d }) {
    try { System.debug(v + ' ' + Math.round(v)); } catch (Exception e) { System.debug(v + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
}
for (Decimal v : new List<Decimal>{ 2147483647, 2147483647.4, 2147483647.5, 2147483648.0, 3000000000.5, -2147483648.0, -2147483649.0, -3000000000.5, 4294967301.0, 10000000000000000000.0 }) {
    try { System.debug(v + ' ' + Math.round(v)); } catch (Exception e) { System.debug(v + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
}
for (Long v : new List<Long>{ 2147483647L, 2147483648L, -2147483649L, 4294967301L }) {
    try { System.debug(v + ' ' + Math.round(v)); } catch (Exception e) { System.debug(v + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
}
Double none = Math.pow(-8.0d, 0.5d);
Double endless = Math.pow(10.0d, 400.0d);
for (Double v : new List<Double>{ none, endless, -endless }) {
    try { System.debug(v + ' ' + Math.round(v)); } catch (Exception e) { System.debug(v + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
    try { System.debug((Integer) Math.floor(v)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
for (Long v : new List<Long>{ 9007199254740993L, -9007199254740993L, 9223372036854775807L }) {
    try { System.debug(v + ' ' + Math.round(v)); } catch (Exception e) { System.debug(v + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
}
