// indexOfDifference of two Strings.
try { System.debug('equal: [' + 'abc'.indexOfDifference('abc') + ']'); } catch (Exception e) { System.debug('equal: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('both empty: [' + ''.indexOfDifference('') + ']'); } catch (Exception e) { System.debug('both empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty text: [' + ''.indexOfDifference('abc') + ']'); } catch (Exception e) { System.debug('empty text: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty other: [' + 'abc'.indexOfDifference('') + ']'); } catch (Exception e) { System.debug('empty other: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('longer other: [' + 'ab'.indexOfDifference('abxyz') + ']'); } catch (Exception e) { System.debug('longer other: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('shorter other: [' + 'abcde'.indexOfDifference('ab') + ']'); } catch (Exception e) { System.debug('shorter other: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('middle: [' + 'abcde'.indexOfDifference('abxyz') + ']'); } catch (Exception e) { System.debug('middle: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('first: [' + 'abc'.indexOfDifference('xyz') + ']'); } catch (Exception e) { System.debug('first: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('case: [' + 'abc'.indexOfDifference('aBc') + ']'); } catch (Exception e) { System.debug('case: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('pair: [' + 'a\uD83D\uDE00'.indexOfDifference('a\uD83D\uDE01') + ']'); } catch (Exception e) { System.debug('pair: ' + e.getTypeName() + ': ' + e.getMessage()); }
