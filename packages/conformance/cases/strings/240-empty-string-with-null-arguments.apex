// The new String methods on an empty String with a null argument, and a start one past the end.
String n = null;
try { System.debug('indexOfAny(n) on empty: [' + ''.indexOfAny(n) + ']'); } catch (Exception e) { System.debug('indexOfAny(n) on empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAnyBut(n) on empty: [' + ''.indexOfAnyBut(n) + ']'); } catch (Exception e) { System.debug('indexOfAnyBut(n) on empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfDifference(n) on empty: [' + ''.indexOfDifference(n) + ']'); } catch (Exception e) { System.debug('indexOfDifference(n) on empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('getLevenshteinDistance(n) on empty: [' + ''.getLevenshteinDistance(n) + ']'); } catch (Exception e) { System.debug('getLevenshteinDistance(n) on empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('getLevenshteinDistance(n, 2) on empty: [' + ''.getLevenshteinDistance(n, 2) + ']'); } catch (Exception e) { System.debug('getLevenshteinDistance(n, 2) on empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('getLevenshteinDistance(a, (Integer) null) on empty: [' + ''.getLevenshteinDistance('a', (Integer) null) + ']'); } catch (Exception e) { System.debug('getLevenshteinDistance(a, (Integer) null) on empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('getLevenshteinDistance(n, -1) on empty: [' + ''.getLevenshteinDistance(n, -1) + ']'); } catch (Exception e) { System.debug('getLevenshteinDistance(n, -1) on empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfIgnoreCase(n, 0) on empty: [' + ''.indexOfIgnoreCase(n, 0) + ']'); } catch (Exception e) { System.debug('indexOfIgnoreCase(n, 0) on empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('lastIndexOfIgnoreCase(n) on empty: [' + ''.lastIndexOfIgnoreCase(n) + ']'); } catch (Exception e) { System.debug('lastIndexOfIgnoreCase(n) on empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('lastIndexOfIgnoreCase(n, 0) on empty: [' + ''.lastIndexOfIgnoreCase(n, 0) + ']'); } catch (Exception e) { System.debug('lastIndexOfIgnoreCase(n, 0) on empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('lastIndexOfIgnoreCase(n, -1) on empty: [' + ''.lastIndexOfIgnoreCase(n, -1) + ']'); } catch (Exception e) { System.debug('lastIndexOfIgnoreCase(n, -1) on empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfIgnoreCase(n, 9) on empty: [' + ''.indexOfIgnoreCase(n, 9) + ']'); } catch (Exception e) { System.debug('indexOfIgnoreCase(n, 9) on empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('center(0, n) on empty: [' + ''.center(0, n) + ']'); } catch (Exception e) { System.debug('center(0, n) on empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('toLowerCase(n) on empty: [' + ''.toLowerCase(n) + ']'); } catch (Exception e) { System.debug('toLowerCase(n) on empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('toUpperCase(n) on empty: [' + ''.toUpperCase(n) + ']'); } catch (Exception e) { System.debug('toUpperCase(n) on empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty sought one past: [' + 'abc'.indexOfIgnoreCase('', 4) + ']'); } catch (Exception e) { System.debug('empty sought one past: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty sought two past: [' + 'abc'.indexOfIgnoreCase('', 5) + ']'); } catch (Exception e) { System.debug('empty sought two past: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty sought one past empty: [' + ''.indexOfIgnoreCase('', 1) + ']'); } catch (Exception e) { System.debug('empty sought one past empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('sought one past: [' + 'abc'.indexOfIgnoreCase('a', 4) + ']'); } catch (Exception e) { System.debug('sought one past: ' + e.getTypeName() + ': ' + e.getMessage()); }
