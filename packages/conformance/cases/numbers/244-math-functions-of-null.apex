// The Math functions of a null Double and a null Decimal.
Double x;
Decimal d;
Double one = 1;
Decimal oneDecimal = 1;
try { System.debug('acos Double ' + Math.acos(x)); } catch (Exception e) { System.debug('acos Double ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('acos Decimal ' + Math.acos(d)); } catch (Exception e) { System.debug('acos Decimal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('asin Double ' + Math.asin(x)); } catch (Exception e) { System.debug('asin Double ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('asin Decimal ' + Math.asin(d)); } catch (Exception e) { System.debug('asin Decimal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('atan Double ' + Math.atan(x)); } catch (Exception e) { System.debug('atan Double ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('atan Decimal ' + Math.atan(d)); } catch (Exception e) { System.debug('atan Decimal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('cbrt Double ' + Math.cbrt(x)); } catch (Exception e) { System.debug('cbrt Double ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('cbrt Decimal ' + Math.cbrt(d)); } catch (Exception e) { System.debug('cbrt Decimal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('cos Double ' + Math.cos(x)); } catch (Exception e) { System.debug('cos Double ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('cos Decimal ' + Math.cos(d)); } catch (Exception e) { System.debug('cos Decimal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('cosh Double ' + Math.cosh(x)); } catch (Exception e) { System.debug('cosh Double ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('cosh Decimal ' + Math.cosh(d)); } catch (Exception e) { System.debug('cosh Decimal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('exp Double ' + Math.exp(x)); } catch (Exception e) { System.debug('exp Double ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('exp Decimal ' + Math.exp(d)); } catch (Exception e) { System.debug('exp Decimal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('log Double ' + Math.log(x)); } catch (Exception e) { System.debug('log Double ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('log Decimal ' + Math.log(d)); } catch (Exception e) { System.debug('log Decimal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('log10 Double ' + Math.log10(x)); } catch (Exception e) { System.debug('log10 Double ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('log10 Decimal ' + Math.log10(d)); } catch (Exception e) { System.debug('log10 Decimal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('signum Double ' + Math.signum(x)); } catch (Exception e) { System.debug('signum Double ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('signum Decimal ' + Math.signum(d)); } catch (Exception e) { System.debug('signum Decimal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('sin Double ' + Math.sin(x)); } catch (Exception e) { System.debug('sin Double ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('sin Decimal ' + Math.sin(d)); } catch (Exception e) { System.debug('sin Decimal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('sinh Double ' + Math.sinh(x)); } catch (Exception e) { System.debug('sinh Double ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('sinh Decimal ' + Math.sinh(d)); } catch (Exception e) { System.debug('sinh Decimal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('tan Double ' + Math.tan(x)); } catch (Exception e) { System.debug('tan Double ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('tan Decimal ' + Math.tan(d)); } catch (Exception e) { System.debug('tan Decimal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('tanh Double ' + Math.tanh(x)); } catch (Exception e) { System.debug('tanh Double ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('tanh Decimal ' + Math.tanh(d)); } catch (Exception e) { System.debug('tanh Decimal ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('atan2 Double null first ' + Math.atan2(x, one)); } catch (Exception e) { System.debug('atan2 Double null first ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('atan2 Double null second ' + Math.atan2(one, x)); } catch (Exception e) { System.debug('atan2 Double null second ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('atan2 Decimal null first ' + Math.atan2(d, oneDecimal)); } catch (Exception e) { System.debug('atan2 Decimal null first ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('atan2 Decimal null second ' + Math.atan2(oneDecimal, d)); } catch (Exception e) { System.debug('atan2 Decimal null second ' + e.getTypeName() + ': ' + e.getMessage()); }
