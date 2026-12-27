// center with sizes around the length of the String and pads of several lengths.
try { System.debug('even gap: [' + 'ab'.center(6) + ']'); } catch (Exception e) { System.debug('even gap: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('odd gap: [' + 'ab'.center(7) + ']'); } catch (Exception e) { System.debug('odd gap: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('one: [' + 'abc'.center(4) + ']'); } catch (Exception e) { System.debug('one: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('equal: [' + 'abc'.center(3) + ']'); } catch (Exception e) { System.debug('equal: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('smaller: [' + 'abcdef'.center(3) + ']'); } catch (Exception e) { System.debug('smaller: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('zero: [' + 'abc'.center(0) + ']'); } catch (Exception e) { System.debug('zero: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('negative: [' + 'abc'.center(-5) + ']'); } catch (Exception e) { System.debug('negative: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty text: [' + ''.center(3) + ']'); } catch (Exception e) { System.debug('empty text: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('null size: [' + 'abc'.center((Integer) null) + ']'); } catch (Exception e) { System.debug('null size: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('padded: [' + 'ab'.center(7, 'x') + ']'); } catch (Exception e) { System.debug('padded: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('long pad: [' + 'a'.center(10, 'xyz') + ']'); } catch (Exception e) { System.debug('long pad: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('long pad short gap: [' + 'ab'.center(3, 'xyz') + ']'); } catch (Exception e) { System.debug('long pad short gap: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty pad: [' + 'ab'.center(6, '') + ']'); } catch (Exception e) { System.debug('empty pad: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty pad smaller: [' + 'abc'.center(1, '') + ']'); } catch (Exception e) { System.debug('empty pad smaller: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('pad smaller: [' + 'abc'.center(2, 'x') + ']'); } catch (Exception e) { System.debug('pad smaller: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('pad zero: [' + 'abc'.center(0, 'x') + ']'); } catch (Exception e) { System.debug('pad zero: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('pad negative: [' + 'abc'.center(-1, 'x') + ']'); } catch (Exception e) { System.debug('pad negative: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('pad empty text: [' + ''.center(5, 'ab') + ']'); } catch (Exception e) { System.debug('pad empty text: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('pad null size: [' + 'abc'.center((Integer) null, 'x') + ']'); } catch (Exception e) { System.debug('pad null size: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('pad null string smaller: [' + 'abc'.center(1, (String) null) + ']'); } catch (Exception e) { System.debug('pad null string smaller: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('pad null both: [' + 'abc'.center((Integer) null, (String) null) + ']'); } catch (Exception e) { System.debug('pad null both: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('pair: [' + '\uD83D\uDE00'.center(5, '*') + ']'); } catch (Exception e) { System.debug('pair: ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('pair pad: [' + String.join('a'.center(4, '\uD83D\uDE00').getChars(), ',') + ']'); } catch (Exception e) { System.debug('pair pad: ' + e.getTypeName() + ': ' + e.getMessage()); }
