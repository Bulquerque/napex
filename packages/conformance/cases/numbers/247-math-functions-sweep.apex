// The Math functions over many Doubles and Decimals, to the last digit; cbrt and tanh to 13 places, as the last one differs between Salesforce instances.
for (Integer i = -40; i <= 40; i++) { Double x = i / 41.0d; Decimal d = Decimal.valueOf(x); System.debug('acos ' + x + ' ' + Math.acos(x) + ' ' + Math.acos(d)); }
for (Integer i = -40; i <= 40; i++) { Double x = i / 41.0d; Decimal d = Decimal.valueOf(x); System.debug('asin ' + x + ' ' + Math.asin(x) + ' ' + Math.asin(d)); }
for (Integer i = -40; i <= 40; i++) { Double x = i * 0.37d; Decimal d = Decimal.valueOf(x); System.debug('atan ' + x + ' ' + Math.atan(x) + ' ' + Math.atan(d)); }
for (Integer i = -40; i <= 40; i++) { Double x = i * 0.37d; Decimal d = Decimal.valueOf(x); System.debug('cbrt ' + x + ' ' + Decimal.valueOf(Math.cbrt(x)).setScale(13) + ' ' + Decimal.valueOf(Math.cbrt(d)).setScale(13)); }
for (Integer i = -40; i <= 40; i++) { Double x = i * 0.37d; Decimal d = Decimal.valueOf(x); System.debug('cos ' + x + ' ' + Math.cos(x) + ' ' + Math.cos(d)); }
for (Integer i = -40; i <= 40; i++) { Double x = i * 0.37d; Decimal d = Decimal.valueOf(x); System.debug('cosh ' + x + ' ' + Math.cosh(x) + ' ' + Math.cosh(d)); }
for (Integer i = -40; i <= 40; i++) { Double x = i * 0.37d; Decimal d = Decimal.valueOf(x); System.debug('exp ' + x + ' ' + Math.exp(x) + ' ' + Math.exp(d)); }
for (Integer i = -40; i <= 40; i++) { Double x = (i + 41) * 0.73d; Decimal d = Decimal.valueOf(x); System.debug('log ' + x + ' ' + Math.log(x) + ' ' + Math.log(d)); }
for (Integer i = -40; i <= 40; i++) { Double x = (i + 41) * 0.73d; Decimal d = Decimal.valueOf(x); System.debug('log10 ' + x + ' ' + Math.log10(x) + ' ' + Math.log10(d)); }
for (Integer i = -40; i <= 40; i++) { Double x = i * 0.37d; Decimal d = Decimal.valueOf(x); System.debug('signum ' + x + ' ' + Math.signum(x) + ' ' + Math.signum(d)); }
for (Integer i = -40; i <= 40; i++) { Double x = i * 0.37d; Decimal d = Decimal.valueOf(x); System.debug('sin ' + x + ' ' + Math.sin(x) + ' ' + Math.sin(d)); }
for (Integer i = -40; i <= 40; i++) { Double x = i * 0.37d; Decimal d = Decimal.valueOf(x); System.debug('sinh ' + x + ' ' + Math.sinh(x) + ' ' + Math.sinh(d)); }
for (Integer i = -40; i <= 40; i++) { Double x = i * 0.37d; Decimal d = Decimal.valueOf(x); System.debug('tan ' + x + ' ' + Math.tan(x) + ' ' + Math.tan(d)); }
for (Integer i = -40; i <= 40; i++) { Double x = i * 0.37d; Decimal d = Decimal.valueOf(x); System.debug('tanh ' + x + ' ' + Decimal.valueOf(Math.tanh(x)).setScale(13) + ' ' + Decimal.valueOf(Math.tanh(d)).setScale(13)); }
for (Integer i = -40; i <= 40; i++) { Double x = i * 0.37d; Decimal d = Decimal.valueOf(x); System.debug('atan2 ' + x + ' ' + Math.atan2(x, 1.7d) + ' ' + Math.atan2(d, 1.7)); }
