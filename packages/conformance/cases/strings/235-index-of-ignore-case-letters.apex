// The case-insensitive searches on letters whose case is not a simple pair.
try { System.debug('first capitals: [' + 'aBcAbC'.indexOfIgnoreCase('bc') + ']'); } catch (Exception e) { System.debug('first capitals: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('from capitals: [' + 'aBcAbC'.indexOfIgnoreCase('bc', 0) + ']'); } catch (Exception e) { System.debug('from capitals: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('last capitals: [' + 'aBcAbC'.lastIndexOfIgnoreCase('bc') + ']'); } catch (Exception e) { System.debug('last capitals: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('first sharp s: [' + 'stra\u00DFe'.indexOfIgnoreCase('SS') + ']'); } catch (Exception e) { System.debug('first sharp s: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('from sharp s: [' + 'stra\u00DFe'.indexOfIgnoreCase('SS', 0) + ']'); } catch (Exception e) { System.debug('from sharp s: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('last sharp s: [' + 'stra\u00DFe'.lastIndexOfIgnoreCase('SS') + ']'); } catch (Exception e) { System.debug('last sharp s: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('first capital sharp s: [' + 'stra\u00DFe'.indexOfIgnoreCase('\u1E9E') + ']'); } catch (Exception e) { System.debug('first capital sharp s: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('from capital sharp s: [' + 'stra\u00DFe'.indexOfIgnoreCase('\u1E9E', 0) + ']'); } catch (Exception e) { System.debug('from capital sharp s: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('last capital sharp s: [' + 'stra\u00DFe'.lastIndexOfIgnoreCase('\u1E9E') + ']'); } catch (Exception e) { System.debug('last capital sharp s: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('first dotted i: [' + 'a\u0130b'.indexOfIgnoreCase('i') + ']'); } catch (Exception e) { System.debug('first dotted i: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('from dotted i: [' + 'a\u0130b'.indexOfIgnoreCase('i', 0) + ']'); } catch (Exception e) { System.debug('from dotted i: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('last dotted i: [' + 'a\u0130b'.lastIndexOfIgnoreCase('i') + ']'); } catch (Exception e) { System.debug('last dotted i: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('first dotless i: [' + 'a\u0131b'.indexOfIgnoreCase('I') + ']'); } catch (Exception e) { System.debug('first dotless i: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('from dotless i: [' + 'a\u0131b'.indexOfIgnoreCase('I', 0) + ']'); } catch (Exception e) { System.debug('from dotless i: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('last dotless i: [' + 'a\u0131b'.lastIndexOfIgnoreCase('I') + ']'); } catch (Exception e) { System.debug('last dotless i: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('first after dotted i: [' + '\u0130\u0130xyz'.indexOfIgnoreCase('XY') + ']'); } catch (Exception e) { System.debug('first after dotted i: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('from after dotted i: [' + '\u0130\u0130xyz'.indexOfIgnoreCase('XY', 0) + ']'); } catch (Exception e) { System.debug('from after dotted i: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('last after dotted i: [' + '\u0130\u0130xyz'.lastIndexOfIgnoreCase('XY') + ']'); } catch (Exception e) { System.debug('last after dotted i: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('first long s: [' + 'a\u017Fb'.indexOfIgnoreCase('S') + ']'); } catch (Exception e) { System.debug('first long s: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('from long s: [' + 'a\u017Fb'.indexOfIgnoreCase('S', 0) + ']'); } catch (Exception e) { System.debug('from long s: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('last long s: [' + 'a\u017Fb'.lastIndexOfIgnoreCase('S') + ']'); } catch (Exception e) { System.debug('last long s: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('first kelvin: [' + 'a\u212Ab'.indexOfIgnoreCase('k') + ']'); } catch (Exception e) { System.debug('first kelvin: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('from kelvin: [' + 'a\u212Ab'.indexOfIgnoreCase('k', 0) + ']'); } catch (Exception e) { System.debug('from kelvin: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('last kelvin: [' + 'a\u212Ab'.lastIndexOfIgnoreCase('k') + ']'); } catch (Exception e) { System.debug('last kelvin: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('first final sigma: [' + 'a\u03C2b'.indexOfIgnoreCase('\u03A3') + ']'); } catch (Exception e) { System.debug('first final sigma: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('from final sigma: [' + 'a\u03C2b'.indexOfIgnoreCase('\u03A3', 0) + ']'); } catch (Exception e) { System.debug('from final sigma: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('last final sigma: [' + 'a\u03C2b'.lastIndexOfIgnoreCase('\u03A3') + ']'); } catch (Exception e) { System.debug('last final sigma: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('first micro: [' + 'a\u00B5b'.indexOfIgnoreCase('\u039C') + ']'); } catch (Exception e) { System.debug('first micro: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('from micro: [' + 'a\u00B5b'.indexOfIgnoreCase('\u039C', 0) + ']'); } catch (Exception e) { System.debug('from micro: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('last micro: [' + 'a\u00B5b'.lastIndexOfIgnoreCase('\u039C') + ']'); } catch (Exception e) { System.debug('last micro: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('first title case: [' + 'a\u01C5b'.indexOfIgnoreCase('\u01C6') + ']'); } catch (Exception e) { System.debug('first title case: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('from title case: [' + 'a\u01C5b'.indexOfIgnoreCase('\u01C6', 0) + ']'); } catch (Exception e) { System.debug('from title case: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('last title case: [' + 'a\u01C5b'.lastIndexOfIgnoreCase('\u01C6') + ']'); } catch (Exception e) { System.debug('last title case: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('first pair: [' + 'a\uD801\uDC28b'.indexOfIgnoreCase('\uD801\uDC00') + ']'); } catch (Exception e) { System.debug('first pair: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('from pair: [' + 'a\uD801\uDC28b'.indexOfIgnoreCase('\uD801\uDC00', 0) + ']'); } catch (Exception e) { System.debug('from pair: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('last pair: [' + 'a\uD801\uDC28b'.lastIndexOfIgnoreCase('\uD801\uDC00') + ']'); } catch (Exception e) { System.debug('last pair: ' + e.getTypeName() + ': ' + e.getMessage()); }
