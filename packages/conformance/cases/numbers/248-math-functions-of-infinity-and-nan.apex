// The Math functions of a Double that is infinite, no number or a negative zero.
Double infinite = -Math.log(0.0d);
Double none = Math.log(-1.0d);
Double negativeZero = -1.0d / infinite;
List<Double> inputs = new List<Double>{ infinite, -infinite, none, negativeZero };
for (Double x : inputs) try { System.debug('acos ' + x + ' ' + Math.acos(x)); } catch (Exception e) { System.debug('acos ' + x + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Double x : inputs) try { System.debug('asin ' + x + ' ' + Math.asin(x)); } catch (Exception e) { System.debug('asin ' + x + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Double x : inputs) try { System.debug('atan ' + x + ' ' + Math.atan(x)); } catch (Exception e) { System.debug('atan ' + x + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Double x : inputs) try { System.debug('cbrt ' + x + ' ' + Math.cbrt(x)); } catch (Exception e) { System.debug('cbrt ' + x + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Double x : inputs) try { System.debug('cos ' + x + ' ' + Math.cos(x)); } catch (Exception e) { System.debug('cos ' + x + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Double x : inputs) try { System.debug('cosh ' + x + ' ' + Math.cosh(x)); } catch (Exception e) { System.debug('cosh ' + x + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Double x : inputs) try { System.debug('exp ' + x + ' ' + Math.exp(x)); } catch (Exception e) { System.debug('exp ' + x + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Double x : inputs) try { System.debug('log ' + x + ' ' + Math.log(x)); } catch (Exception e) { System.debug('log ' + x + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Double x : inputs) try { System.debug('log10 ' + x + ' ' + Math.log10(x)); } catch (Exception e) { System.debug('log10 ' + x + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Double x : inputs) try { System.debug('signum ' + x + ' ' + Math.signum(x)); } catch (Exception e) { System.debug('signum ' + x + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Double x : inputs) try { System.debug('sin ' + x + ' ' + Math.sin(x)); } catch (Exception e) { System.debug('sin ' + x + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Double x : inputs) try { System.debug('sinh ' + x + ' ' + Math.sinh(x)); } catch (Exception e) { System.debug('sinh ' + x + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Double x : inputs) try { System.debug('tan ' + x + ' ' + Math.tan(x)); } catch (Exception e) { System.debug('tan ' + x + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Double x : inputs) try { System.debug('tanh ' + x + ' ' + Math.tanh(x)); } catch (Exception e) { System.debug('tanh ' + x + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Double y : inputs) for (Double x : inputs) try { System.debug('atan2 ' + y + ' ' + x + ' ' + Math.atan2(y, x)); } catch (Exception e) { System.debug('atan2 ' + e.getTypeName() + ': ' + e.getMessage()); }
for (Double x : inputs) System.debug('atan2 ' + x + ' 1.0 ' + Math.atan2(x, 1.0d) + ' ' + Math.atan2(1.0d, x) + ' ' + Math.atan2(-1.0d, x));
