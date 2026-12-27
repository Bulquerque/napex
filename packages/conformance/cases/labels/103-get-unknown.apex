// Label.get of a label, a namespace or a name the org lacks, and with null and empty arguments.
try { System.debug('unknown [' + System.Label.get('', 'Sb_Nope') + ']'); } catch (Exception e) { System.debug('unknown ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('unknown null ns [' + System.Label.get(null, 'Sb_Nope') + ']'); } catch (Exception e) { System.debug('unknown null ns ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('unknown case [' + System.Label.get('', 'sB_nOpE') + ']'); } catch (Exception e) { System.debug('unknown case ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('null name [' + System.Label.get('', null) + ']'); } catch (Exception e) { System.debug('null name ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('empty name [' + System.Label.get('', '') + ']'); } catch (Exception e) { System.debug('empty name ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('both null [' + System.Label.get(null, null) + ']'); } catch (Exception e) { System.debug('both null ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('other ns [' + System.Label.get('Sb_NoNs', 'Sb_Hello') + ']'); } catch (Exception e) { System.debug('other ns ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('package ns [' + System.Label.get('btcdev', 'Sb_Hello') + ']'); } catch (Exception e) { System.debug('package ns ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('other ns unknown [' + System.Label.get('Sb_NoNs', 'Sb_Nope') + ']'); } catch (Exception e) { System.debug('other ns unknown ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('dotted [' + System.Label.get('', 'Sb_NoNs.Sb_Hello') + ']'); } catch (Exception e) { System.debug('dotted ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('unknown is null ' + (System.Label.get('', 'Sb_Nope') == null)); } catch (Exception e) { System.debug('unknown is null ' + e.getTypeName() + ': ' + e.getMessage()); }
