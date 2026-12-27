// Label.translationExists by argument and by language code, for a label with no translation.
try { System.debug('en_US [' + Label.translationExists('', 'Sb_Hello', 'en_US') + ']'); } catch (Exception e) { System.debug('en_US ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('es [' + Label.translationExists('', 'Sb_Hello', 'es') + ']'); } catch (Exception e) { System.debug('es ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('null ns [' + Label.translationExists(null, 'Sb_Hello', 'en_US') + ']'); } catch (Exception e) { System.debug('null ns ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('case [' + Label.translationExists('', 'sb_hello', 'EN_us') + ']'); } catch (Exception e) { System.debug('case ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('unknown [' + Label.translationExists('', 'Sb_Nope', 'en_US') + ']'); } catch (Exception e) { System.debug('unknown ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('unknown es [' + Label.translationExists('', 'Sb_Nope', 'es') + ']'); } catch (Exception e) { System.debug('unknown es ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('other ns [' + Label.translationExists('Sb_NoNs', 'Sb_Hello', 'en_US') + ']'); } catch (Exception e) { System.debug('other ns ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('xx [' + Label.translationExists('', 'Sb_Hello', 'xx') + ']'); } catch (Exception e) { System.debug('xx ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('null lang [' + Label.translationExists('', 'Sb_Hello', null) + ']'); } catch (Exception e) { System.debug('null lang ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty lang [' + Label.translationExists('', 'Sb_Hello', '') + ']'); } catch (Exception e) { System.debug('empty lang ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('null name [' + Label.translationExists('', null, 'en_US') + ']'); } catch (Exception e) { System.debug('null name ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty name [' + Label.translationExists('', '', 'en_US') + ']'); } catch (Exception e) { System.debug('empty name ' + e.getTypeName() + ': ' + e.getMessage()); }
for (String code : new List<String>{ 'ES', 'es_ES', 'es_MX', 'es_US', 'fr', 'fr_CA', 'de', 'it', 'ja', 'ko', 'sv', 'da', 'fi', 'ru', 'no', 'nl_NL', 'pt_BR', 'pt_PT', 'zh_CN', 'zh_TW', 'th', 'cs', 'pl', 'tr', 'hu', 'el', 'bg', 'ro', 'vi', 'uk', 'in', 'iw', 'he', 'id', 'ar', 'hr', 'sk', 'sl', 'en', 'en_GB', 'en_AU', 'en_IN', 'en-US', ' es', 'zz', 'english', 'Spanish' }) {
    try { System.debug(code + ' ' + Label.translationExists('', 'Sb_Hello', code)); } catch (Exception e) { System.debug(code + ' ' + e.getTypeName() + ': ' + e.getMessage()); }
}
try { System.debug(Label.translationExists(null, null, null)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Label.get(null, null, null)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Label.translationExists('', 'Sb_Nope', null)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Label.get('', 'Sb_Hello')); Label.get('', 'Sb_Nope'); } catch (System.InvalidParameterValueException e) { System.debug('typed catch'); }
