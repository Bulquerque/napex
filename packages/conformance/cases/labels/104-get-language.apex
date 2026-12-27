// Label.get with a language code, for a label with no translation, and its argument errors.
try { System.debug('en_US [' + Label.get('', 'Sb_Hello', 'en_US') + ']'); } catch (Exception e) { System.debug('en_US ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('es [' + Label.get('', 'Sb_Hello', 'es') + ']'); } catch (Exception e) { System.debug('es ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('fr [' + Label.get('', 'Sb_Hello', 'fr') + ']'); } catch (Exception e) { System.debug('fr ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('ES case [' + Label.get('', 'Sb_Hello', 'Es') + ']'); } catch (Exception e) { System.debug('ES case ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('user [' + Label.get('', 'Sb_Hello', UserInfo.getLanguage()) + ']'); } catch (Exception e) { System.debug('user ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('null [' + Label.get('', 'Sb_Hello', null) + ']'); } catch (Exception e) { System.debug('null ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty [' + Label.get('', 'Sb_Hello', '') + ']'); } catch (Exception e) { System.debug('empty ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('xx [' + Label.get('', 'Sb_Hello', 'xx') + ']'); } catch (Exception e) { System.debug('xx ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('word [' + Label.get('', 'Sb_Hello', 'english') + ']'); } catch (Exception e) { System.debug('word ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('null ns [' + Label.get(null, 'Sb_Hello', 'es') + ']'); } catch (Exception e) { System.debug('null ns ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('unknown es [' + Label.get('', 'Sb_Nope', 'es') + ']'); } catch (Exception e) { System.debug('unknown es ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('unknown null lang [' + Label.get('', 'Sb_Nope', null) + ']'); } catch (Exception e) { System.debug('unknown null lang ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('unknown bad lang [' + Label.get('', 'Sb_Nope', 'xx') + ']'); } catch (Exception e) { System.debug('unknown bad lang ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('other ns [' + Label.get('Sb_NoNs', 'Sb_Hello', 'es') + ']'); } catch (Exception e) { System.debug('other ns ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('null name [' + Label.get('', null, 'es') + ']'); } catch (Exception e) { System.debug('null name ' + e.getTypeName() + ': ' + e.getMessage()); }
