// indexOfAny and indexOfAnyBut with a set of characters.
try { System.debug('indexOfAny middle: [' + 'zzabyycdxx'.indexOfAny('by') + ']'); } catch (Exception e) { System.debug('indexOfAny middle: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAny order of the set: [' + 'zzabyycdxx'.indexOfAny('yb') + ']'); } catch (Exception e) { System.debug('indexOfAny order of the set: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAny first: [' + 'aba'.indexOfAny('a') + ']'); } catch (Exception e) { System.debug('indexOfAny first: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAny none: [' + 'abc'.indexOfAny('xyz') + ']'); } catch (Exception e) { System.debug('indexOfAny none: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAny all: [' + 'abab'.indexOfAny('ab') + ']'); } catch (Exception e) { System.debug('indexOfAny all: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAny case: [' + 'abc'.indexOfAny('AB') + ']'); } catch (Exception e) { System.debug('indexOfAny case: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAny empty set: [' + 'abc'.indexOfAny('') + ']'); } catch (Exception e) { System.debug('indexOfAny empty set: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAny empty text: [' + ''.indexOfAny('ab') + ']'); } catch (Exception e) { System.debug('indexOfAny empty text: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAny both empty: [' + ''.indexOfAny('') + ']'); } catch (Exception e) { System.debug('indexOfAny both empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAny pair: [' + 'ab\uD83D\uDE00'.indexOfAny('\uD83D\uDE00') + ']'); } catch (Exception e) { System.debug('indexOfAny pair: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAny other pair: [' + 'a\uD83D\uDE00'.indexOfAny('\uD83D\uDE01') + ']'); } catch (Exception e) { System.debug('indexOfAny other pair: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAny pair and its twin: [' + '\uD83D\uDE00\uD83D\uDE01'.indexOfAny('\uD83D\uDE00') + ']'); } catch (Exception e) { System.debug('indexOfAny pair and its twin: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAny accent: [' + 'cafe\u00E9'.indexOfAny('\u00E9') + ']'); } catch (Exception e) { System.debug('indexOfAny accent: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAnyBut middle: [' + 'zzabyycdxx'.indexOfAnyBut('by') + ']'); } catch (Exception e) { System.debug('indexOfAnyBut middle: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAnyBut order of the set: [' + 'zzabyycdxx'.indexOfAnyBut('yb') + ']'); } catch (Exception e) { System.debug('indexOfAnyBut order of the set: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAnyBut first: [' + 'aba'.indexOfAnyBut('a') + ']'); } catch (Exception e) { System.debug('indexOfAnyBut first: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAnyBut none: [' + 'abc'.indexOfAnyBut('xyz') + ']'); } catch (Exception e) { System.debug('indexOfAnyBut none: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAnyBut all: [' + 'abab'.indexOfAnyBut('ab') + ']'); } catch (Exception e) { System.debug('indexOfAnyBut all: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAnyBut case: [' + 'abc'.indexOfAnyBut('AB') + ']'); } catch (Exception e) { System.debug('indexOfAnyBut case: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAnyBut empty set: [' + 'abc'.indexOfAnyBut('') + ']'); } catch (Exception e) { System.debug('indexOfAnyBut empty set: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAnyBut empty text: [' + ''.indexOfAnyBut('ab') + ']'); } catch (Exception e) { System.debug('indexOfAnyBut empty text: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAnyBut both empty: [' + ''.indexOfAnyBut('') + ']'); } catch (Exception e) { System.debug('indexOfAnyBut both empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAnyBut pair: [' + 'ab\uD83D\uDE00'.indexOfAnyBut('\uD83D\uDE00') + ']'); } catch (Exception e) { System.debug('indexOfAnyBut pair: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAnyBut other pair: [' + 'a\uD83D\uDE00'.indexOfAnyBut('\uD83D\uDE01') + ']'); } catch (Exception e) { System.debug('indexOfAnyBut other pair: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAnyBut pair and its twin: [' + '\uD83D\uDE00\uD83D\uDE01'.indexOfAnyBut('\uD83D\uDE00') + ']'); } catch (Exception e) { System.debug('indexOfAnyBut pair and its twin: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('indexOfAnyBut accent: [' + 'cafe\u00E9'.indexOfAnyBut('\u00E9') + ']'); } catch (Exception e) { System.debug('indexOfAnyBut accent: ' + e.getTypeName() + ': ' + e.getMessage()); }
