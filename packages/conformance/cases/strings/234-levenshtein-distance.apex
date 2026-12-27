// getLevenshteinDistance with and without a threshold.
try { System.debug('kitten: [' + 'kitten'.getLevenshteinDistance('sitting') + ']'); } catch (Exception e) { System.debug('kitten: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('equal: [' + 'abc'.getLevenshteinDistance('abc') + ']'); } catch (Exception e) { System.debug('equal: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('both empty: [' + ''.getLevenshteinDistance('') + ']'); } catch (Exception e) { System.debug('both empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty text: [' + ''.getLevenshteinDistance('abc') + ']'); } catch (Exception e) { System.debug('empty text: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty other: [' + 'abc'.getLevenshteinDistance('') + ']'); } catch (Exception e) { System.debug('empty other: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('case: [' + 'abc'.getLevenshteinDistance('ABC') + ']'); } catch (Exception e) { System.debug('case: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('swap: [' + 'ab'.getLevenshteinDistance('ba') + ']'); } catch (Exception e) { System.debug('swap: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('long first: [' + 'elephant'.getLevenshteinDistance('hippo') + ']'); } catch (Exception e) { System.debug('long first: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('pair: [' + '\uD83D\uDE00'.getLevenshteinDistance('a') + ']'); } catch (Exception e) { System.debug('pair: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('threshold under: [' + 'kitten'.getLevenshteinDistance('sitting', 5) + ']'); } catch (Exception e) { System.debug('threshold under: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('threshold equal to: [' + 'kitten'.getLevenshteinDistance('sitting', 3) + ']'); } catch (Exception e) { System.debug('threshold equal to: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('threshold over: [' + 'kitten'.getLevenshteinDistance('sitting', 2) + ']'); } catch (Exception e) { System.debug('threshold over: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('threshold zero same: [' + 'abc'.getLevenshteinDistance('abc', 0) + ']'); } catch (Exception e) { System.debug('threshold zero same: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('threshold zero differs: [' + 'abc'.getLevenshteinDistance('abd', 0) + ']'); } catch (Exception e) { System.debug('threshold zero differs: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('threshold negative: [' + 'abc'.getLevenshteinDistance('abc', -1) + ']'); } catch (Exception e) { System.debug('threshold negative: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('threshold negative differs: [' + 'abc'.getLevenshteinDistance('xyz', -5) + ']'); } catch (Exception e) { System.debug('threshold negative differs: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('threshold null: [' + 'abc'.getLevenshteinDistance('abd', (Integer) null) + ']'); } catch (Exception e) { System.debug('threshold null: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('threshold empty text: [' + ''.getLevenshteinDistance('abc', 3) + ']'); } catch (Exception e) { System.debug('threshold empty text: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('threshold empty text over: [' + ''.getLevenshteinDistance('abc', 2) + ']'); } catch (Exception e) { System.debug('threshold empty text over: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('threshold empty other over: [' + 'abc'.getLevenshteinDistance('', 2) + ']'); } catch (Exception e) { System.debug('threshold empty other over: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('threshold both empty: [' + ''.getLevenshteinDistance('', 0) + ']'); } catch (Exception e) { System.debug('threshold both empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('threshold empty negative: [' + ''.getLevenshteinDistance('', -1) + ']'); } catch (Exception e) { System.debug('threshold empty negative: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('threshold lengths far apart: [' + 'a'.getLevenshteinDistance('abcdefgh', 2) + ']'); } catch (Exception e) { System.debug('threshold lengths far apart: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('threshold large: [' + 'abc'.getLevenshteinDistance('xyz', 2147483647) + ']'); } catch (Exception e) { System.debug('threshold large: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('threshold null other and null: [' + 'abc'.getLevenshteinDistance((String) null, (Integer) null) + ']'); } catch (Exception e) { System.debug('threshold null other and null: ' + e.getTypeName() + ': ' + e.getMessage()); }
