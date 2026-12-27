// The last digit of Math.cbrt and Math.tanh, which differs between Salesforce instances: recorded on DEU4S (sandbar-conformance-pool1).
for (Double x : new List<Double>{ 11.1d, 5.92d, 3.7d, 0.74d, 12.209999999999999d }) System.debug('cbrt ' + x + ' ' + Math.cbrt(x) + ' ' + Math.cbrt(-x));
System.debug('tanh 0.74 ' + Math.tanh(0.74d) + ' ' + Math.tanh(-0.74d));
