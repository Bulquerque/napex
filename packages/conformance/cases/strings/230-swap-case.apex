// swapCase on ordinary text, an empty String and letters whose case is not a simple pair.
try { System.debug('empty: [' + String.join(''.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('empty: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('mixed: [' + String.join('Hello World 123!'.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('mixed: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('word starts: [' + String.join('the quick\tbrown\nfox'.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('word starts: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('accents: [' + String.join('\u00E9\u00C9\u00F1\u00D1'.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('accents: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('sharp s: [' + String.join('\u00DF\u1E9E'.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('sharp s: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('dotted i: [' + String.join('\u0130\u0131iI'.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('dotted i: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('title case: [' + String.join('\u01C4\u01C5\u01C6'.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('title case: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('greek: [' + String.join('\u03A3\u03C3\u03C2\u039F\u0394\u039F\u03A3'.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('greek: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('greek iota: [' + String.join('\u1FB3\u1FBC\u0345'.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('greek iota: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('cyrillic: [' + String.join('\u0436\u0416'.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('cyrillic: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('ligature: [' + String.join('\uFB01\u0149\u01F0\u0587'.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('ligature: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('micro and long s: [' + String.join('\u00B5\u017F\u00FF'.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('micro and long s: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('letterlike: [' + String.join('\u212A\u212B\u2126'.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('letterlike: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('circled and roman: [' + String.join('\u24D0\u24B6\u2170\u2160'.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('circled and roman: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('ordinals: [' + String.join('\u00AA\u00BA\u02B0'.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('ordinals: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('pairs: [' + String.join('\uD801\uDC28\uD801\uDC00\uD83D\uDE00'.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('pairs: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('georgian: [' + String.join('\u10D0\u1C90'.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('georgian: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('cherokee: [' + String.join('\u13A0\uAB70'.swapCase().getChars(), ',') + ']'); } catch (Exception e) { System.debug('cherokee: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('text: [' + 'Hello World'.swapCase() + ']'); } catch (Exception e) { System.debug('text: ' + e.getTypeName() + ': ' + e.getMessage()); }
