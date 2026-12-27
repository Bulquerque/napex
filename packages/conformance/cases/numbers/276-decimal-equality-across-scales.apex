// Where collections tell two Decimals of one value and different scales apart.
Decimal a = Decimal.valueOf('1E2');
Decimal hundred = Decimal.valueOf('100');
System.debug(new Set<Decimal>{ a, hundred }.size());
System.debug(new Set<Decimal>{ a }.contains(a));
System.debug(new Set<Decimal>{ a }.contains(Decimal.valueOf('1E2')));
System.debug(new Set<Decimal>{ hundred }.contains(a));
System.debug(new Set<Decimal>{ hundred }.contains(Decimal.valueOf('100.0')));
System.debug(new Set<Decimal>{ 1.0 }.contains(1.00));
System.debug(new List<Decimal>{ hundred }.contains(Decimal.valueOf('100.0')));
System.debug(new List<Decimal>{ a } == new List<Decimal>{ hundred });
System.debug(new Map<Decimal, String>{ a => 'x' }.get(hundred));
System.debug(new Map<Decimal, String>{ a => 'x' }.get(Decimal.valueOf('1E2')));
System.debug(new Map<Decimal, String>{ 100.0 => 'x' }.get(100));
System.debug(new List<Decimal>{ a, hundred }.indexOf(hundred));
System.debug(a.hashCode() + ' ' + Decimal.valueOf('100.00').hashCode() + ' ' + Decimal.valueOf('1.5').hashCode() + ' ' + Decimal.valueOf('1.50').hashCode());
