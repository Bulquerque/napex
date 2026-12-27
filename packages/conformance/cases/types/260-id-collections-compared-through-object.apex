// Whether == converts the texts of a list or a map through Object, on one side or both.
Id i = '001000000000001';
List<Id> ids = new List<Id>{ i };
List<String> bad = new List<String>{ 'x' };
Map<String, Id> byName = new Map<String, Id>{ 'a' => i };
Map<String, String> badMap = new Map<String, String>{ 'a' => 'x' };
Object oIds = ids;
Object oBad = bad;
Object oByName = byName;
Object oBadMap = badMap;
try { System.debug('l1 ' + (oIds == oBad)); } catch (Exception e) { System.debug('l1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l2 ' + (ids == oBad)); } catch (Exception e) { System.debug('l2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l3 ' + (oIds == bad)); } catch (Exception e) { System.debug('l3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l4 ' + oIds.equals(oBad)); } catch (Exception e) { System.debug('l4 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m1 ' + (byName == oBadMap)); } catch (Exception e) { System.debug('m1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m2 ' + (oByName == badMap)); } catch (Exception e) { System.debug('m2 ' + e.getTypeName() + ': ' + e.getMessage()); }
