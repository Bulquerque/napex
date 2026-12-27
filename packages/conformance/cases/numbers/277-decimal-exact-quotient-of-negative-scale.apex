// The scale of an exact quotient of / that lands above the units, or would.
for (List<String> pair : new List<List<String>>{
  new List<String>{ '1E4', '1E2' }, new List<String>{ '1E4', '1' }, new List<String>{ '1E2', '0.5' }, new List<String>{ '-1E2', '0.5' },
  new List<String>{ '1.5E3', '5' }, new List<String>{ '1.50E3', '5' }, new List<String>{ '1.00E3', '1E1' }, new List<String>{ '2.50E3', '1E-1' },
  new List<String>{ '12E5', '1E2' }, new List<String>{ '1E5', '1E5' }, new List<String>{ '1E2', '1E-3' }, new List<String>{ '1E2', '1E3' },
  new List<String>{ '1000', '0.1' }, new List<String>{ '1000', '0.5' }, new List<String>{ '100', '0.01' }, new List<String>{ '1000', '1' },
  new List<String>{ '3E2', '1E0' }, new List<String>{ '1E40', '2' }, new List<String>{ '1E40', '1E-40' }, new List<String>{ '1E-40', '1E40' },
  new List<String>{ '0', '1E5' }, new List<String>{ '1E5', '7' }, new List<String>{ '123E3', '1.23' }, new List<String>{ '5000', '2E2' }
}) {
  Decimal q = Decimal.valueOf(pair[0]) / Decimal.valueOf(pair[1]);
  System.debug(pair[0] + ' / ' + pair[1] + ' => ' + q + ' | scale ' + q.scale() + ' precision ' + q.precision());
}
