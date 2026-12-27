// Label.get and Label.translationExists by language code, of a label with no translation.
for (String code : new List<String>{ 'en_US', 'en', 'en_GB', 'en_AU', 'en_IN', 'en_CA', 'en_IE', 'en_SG', 'en_ZA', 'en_NZ', 'es', 'es_ES', 'es_MX', 'es_US', 'es_AR', 'fr', 'fr_CA', 'fr_BE', 'fr_CH', 'de', 'de_AT', 'de_CH', 'it', 'it_CH', 'ja', 'ko', 'sv', 'da', 'fi', 'ru', 'no', 'nl_NL', 'nl_BE', 'pt_BR', 'pt_PT', 'zh_CN', 'zh_TW', 'zh_HK', 'th', 'cs', 'pl', 'tr', 'hu', 'el', 'bg', 'ro', 'vi', 'uk', 'in', 'iw', 'he', 'id', 'ar', 'ar_EG', 'hr', 'sk', 'sl', 'et', 'lv', 'lt', 'ms', 'is', 'sr', 'EN_US', 'en-US', ' es', 'xx', 'zz', 'english', 'spanish' }) {
  String got;
  try { got = '[' + Label.get('', 'Sb_Hello', code) + ']'; } catch (Exception e) { got = e.getTypeName() + ': ' + e.getMessage(); }
  String exists;
  try { exists = String.valueOf(Label.translationExists('', 'Sb_Hello', code)); } catch (Exception e) { exists = e.getTypeName() + ': ' + e.getMessage(); }
  System.debug(code + ' ' + got + ' ' + exists);
}
