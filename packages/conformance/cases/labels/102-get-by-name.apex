// Label.get by name: the namespace argument, the case of the call and of the name, and a formatted value.
try { System.debug('empty ns [' + System.Label.get('', 'Sb_Hello') + ']'); } catch (Exception e) { System.debug('empty ns ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('null ns [' + System.Label.get(null, 'Sb_Hello') + ']'); } catch (Exception e) { System.debug('null ns ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('no System [' + Label.get('', 'Sb_Hello') + ']'); } catch (Exception e) { System.debug('no System ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('case [' + LABEL.GET('', 'sB_hELLO') + ']'); } catch (Exception e) { System.debug('case ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('format [' + String.format(Label.get(null, 'Sb_Format'), new List<String>{ 'a', 'b' }) + ']'); } catch (Exception e) { System.debug('format ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('c ns [' + System.Label.get('c', 'Sb_Hello') + ']'); } catch (Exception e) { System.debug('c ns ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('C ns [' + System.Label.get('C', 'Sb_Hello') + ']'); } catch (Exception e) { System.debug('C ns ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('blank ns [' + System.Label.get(' ', 'Sb_Hello') + ']'); } catch (Exception e) { System.debug('blank ns ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('padded name [' + System.Label.get('', ' Sb_Hello ') + ']'); } catch (Exception e) { System.debug('padded name ' + e.getTypeName() + ': ' + e.getMessage()); }
String ns;
String name = 'Sb_' + 'Hello';
try { System.debug('variables [' + System.Label.get(ns, name) + ']'); } catch (Exception e) { System.debug('variables ' + e.getTypeName() + ': ' + e.getMessage()); }
