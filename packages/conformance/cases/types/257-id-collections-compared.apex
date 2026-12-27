// What == and equals make of sets and maps of Ids beside those of texts that are no Id, directly where the org compiles it and through Object.
Id i = '001000000000001';
Set<Id> ids = new Set<Id>{ i };
Set<String> bad = new Set<String>{ 'x' };
Set<String> empty = new Set<String>{ '' };
Set<String> short15 = new Set<String>{ '001000000000001' };
Set<String> long18 = new Set<String>{ '001000000000001AAA' };
Object oIds = ids;
Object oBad = bad;
Map<String, Id> byName = new Map<String, Id>{ 'a' => i };
Map<String, String> badMap = new Map<String, String>{ 'a' => 'x' };
Map<String, String> emptyMap = new Map<String, String>{ 'a' => '' };
Map<String, String> shortMap = new Map<String, String>{ 'a' => '001000000000001' };
Map<String, String> longMap = new Map<String, String>{ 'a' => '001000000000001AAA' };
Object oByName = byName;
Object oBadMap = badMap;
try { System.debug('s1 ' + (ids == oBad)); } catch (Exception e) { System.debug('s1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s2 ' + (oBad == ids)); } catch (Exception e) { System.debug('s2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s3 ' + (oIds == oBad)); } catch (Exception e) { System.debug('s3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s4 ' + (ids != oBad)); } catch (Exception e) { System.debug('s4 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s5 ' + ids.equals(bad)); } catch (Exception e) { System.debug('s5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s6 ' + bad.equals(ids)); } catch (Exception e) { System.debug('s6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s7 ' + oIds.equals(oBad)); } catch (Exception e) { System.debug('s7 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s8 ' + (ids == (Object) empty)); } catch (Exception e) { System.debug('s8 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s9 ' + (ids == (Object) short15)); } catch (Exception e) { System.debug('s9 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s10 ' + (ids == (Object) long18)); } catch (Exception e) { System.debug('s10 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m1 ' + (byName == badMap)); } catch (Exception e) { System.debug('m1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m2 ' + (badMap == byName)); } catch (Exception e) { System.debug('m2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m3 ' + (byName != badMap)); } catch (Exception e) { System.debug('m3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m4 ' + byName.equals(badMap)); } catch (Exception e) { System.debug('m4 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m5 ' + (oByName == oBadMap)); } catch (Exception e) { System.debug('m5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m6 ' + (byName == emptyMap)); } catch (Exception e) { System.debug('m6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m7 ' + (byName == shortMap)); } catch (Exception e) { System.debug('m7 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m8 ' + (byName == longMap)); } catch (Exception e) { System.debug('m8 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m9 ' + (shortMap == byName)); } catch (Exception e) { System.debug('m9 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('o1 ' + (new List<Object>{ byName }.contains(badMap))); } catch (Exception e) { System.debug('o1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s11 ' + (ids == (Object) new Set<String>{ 'x', 'y' })); } catch (Exception e) { System.debug('s11 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s12 ' + (new Set<Id>() == (Object) bad)); } catch (Exception e) { System.debug('s12 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s13 ' + (ids == (Object) new Set<String>{ null })); } catch (Exception e) { System.debug('s13 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s14 ' + (ids == (Object) new Set<String>())); } catch (Exception e) { System.debug('s14 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m10 ' + (byName == new Map<String, String>{ 'a' => 'x', 'b' => 'y' })); } catch (Exception e) { System.debug('m10 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m11 ' + (byName == new Map<String, String>{ 'b' => 'x' })); } catch (Exception e) { System.debug('m11 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m12 ' + (byName == new Map<String, String>{ 'a' => null })); } catch (Exception e) { System.debug('m12 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m13 ' + (new Map<String, Id>() == new Map<String, String>{ 'a' => 'x' })); } catch (Exception e) { System.debug('m13 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m14 ' + (new Map<String, Id>() == new Map<String, String>())); } catch (Exception e) { System.debug('m14 ' + e.getTypeName() + ': ' + e.getMessage()); }
