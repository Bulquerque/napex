// isAsciiPrintable on the edges of printable ASCII.
try { System.debug('empty: [' + ''.isAsciiPrintable() + ']'); } catch (Exception e) { System.debug('empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('space: [' + ' '.isAsciiPrintable() + ']'); } catch (Exception e) { System.debug('space: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('text: [' + 'abc XYZ 019'.isAsciiPrintable() + ']'); } catch (Exception e) { System.debug('text: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('punctuation: [' + '!"#$%&\'()*+,-./:;<=>?@[\\]^_`{|}~'.isAsciiPrintable() + ']'); } catch (Exception e) { System.debug('punctuation: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('tilde: [' + '~'.isAsciiPrintable() + ']'); } catch (Exception e) { System.debug('tilde: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('tab: [' + 'a\tb'.isAsciiPrintable() + ']'); } catch (Exception e) { System.debug('tab: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('newline: [' + 'a\nb'.isAsciiPrintable() + ']'); } catch (Exception e) { System.debug('newline: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('return: [' + '\r'.isAsciiPrintable() + ']'); } catch (Exception e) { System.debug('return: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('unit separator: [' + '\u001F'.isAsciiPrintable() + ']'); } catch (Exception e) { System.debug('unit separator: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('delete: [' + '\u007F'.isAsciiPrintable() + ']'); } catch (Exception e) { System.debug('delete: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('accent: [' + '\u00E9'.isAsciiPrintable() + ']'); } catch (Exception e) { System.debug('accent: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('no break space: [' + '\u00A0'.isAsciiPrintable() + ']'); } catch (Exception e) { System.debug('no break space: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('full width: [' + '\uFF21'.isAsciiPrintable() + ']'); } catch (Exception e) { System.debug('full width: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('pair: [' + '\uD83D\uDE00'.isAsciiPrintable() + ']'); } catch (Exception e) { System.debug('pair: ' + e.getTypeName() + ': ' + e.getMessage()); }
