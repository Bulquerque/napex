// Whether searching a collection for a text that is no Id beside an Id converts it, and what String.equals makes of an Id.
String s15 = '001000000000001';
String s18 = '001000000000001AAA';
String bad = 'x';
String none = '';
String zeros = '000000000000000';
String wrong = '001000000000001aaa';
String nil;
Id i = s15;
Id nid;
Object oId = i;
Object oId2 = i;
Object oText = s15;
Object oLong = s18;
Object oBad = bad;
Object oNone = none;
Object oZeros = zeros;
Object oFive = 5;
Object oNil;
try { System.debug('c1 ' + (new List<Id>{ i }.contains(s15))); } catch (Exception e) { System.debug('c1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('c2 ' + (new List<Id>{ i }.indexOf(s15))); } catch (Exception e) { System.debug('c2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('c5 ' + (new List<Id>{ i }.contains(none))); } catch (Exception e) { System.debug('c5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('c6 ' + (new List<Id>{ i }.indexOf(zeros))); } catch (Exception e) { System.debug('c6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('c7 ' + (new List<Object>{ oId }.contains(s15))); } catch (Exception e) { System.debug('c7 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('c8 ' + (new List<String>{ s15 }.contains(i))); } catch (Exception e) { System.debug('c8 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('c9 ' + (new List<Object>{ oText }.contains(oId))); } catch (Exception e) { System.debug('c9 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s1 ' + (new Set<Id>{ i }.contains(s15))); } catch (Exception e) { System.debug('s1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s3 ' + (new Set<Id>{ i }.contains(none))); } catch (Exception e) { System.debug('s3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s4 ' + (new Set<Id>{ i }.contains(zeros))); } catch (Exception e) { System.debug('s4 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s5 ' + (new Set<Id>{ i }.contains(wrong))); } catch (Exception e) { System.debug('s5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s6 ' + (new Set<Object>{ oId }.contains(s15))); } catch (Exception e) { System.debug('s6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s7 ' + (new Set<Id>{ i }.contains(nil))); } catch (Exception e) { System.debug('s7 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m1 ' + (new Map<Id, String>{ i => 'a' }.containsKey(s15))); } catch (Exception e) { System.debug('m1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m3 ' + (new Map<Id, String>{ i => 'a' }.get(none))); } catch (Exception e) { System.debug('m3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e1 ' + (s15.equals(oId))); } catch (Exception e) { System.debug('e1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e2 ' + (s15.equals(i))); } catch (Exception e) { System.debug('e2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e3 ' + (s18.equals(i))); } catch (Exception e) { System.debug('e3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e4 ' + (s15.equals(s18))); } catch (Exception e) { System.debug('e4 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e5 ' + (s15.equals(oLong))); } catch (Exception e) { System.debug('e5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e6 ' + (none.equals(oId))); } catch (Exception e) { System.debug('e6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e7 ' + (wrong.equals(oId))); } catch (Exception e) { System.debug('e7 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l1 ' + (new List<Id>{ i } == new List<String>{ s15 })); } catch (Exception e) { System.debug('l1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l2 ' + (new List<String>{ bad } == new List<Id>{ i })); } catch (Exception e) { System.debug('l2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l3 ' + (new List<Id>{ i }.equals(new List<String>{ bad }))); } catch (Exception e) { System.debug('l3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l4 ' + (new List<Id>{ i } != new List<String>{ none })); } catch (Exception e) { System.debug('l4 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l5 ' + (new List<Object>{ oId } == new List<String>{ bad })); } catch (Exception e) { System.debug('l5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l6 ' + (new List<Id>{ i } == new List<Object>{ oBad })); } catch (Exception e) { System.debug('l6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l8 ' + (new List<Id>{ i } == new List<String>{ bad })); } catch (Exception e) { System.debug('l8 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l9 ' + (new List<Id>{ i } != new List<String>{ bad })); } catch (Exception e) { System.debug('l9 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l10 ' + (new List<Id>{ i } == new List<String>{ zeros })); } catch (Exception e) { System.debug('l10 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l11 ' + (new List<Id>{ i } == new List<String>{ none })); } catch (Exception e) { System.debug('l11 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l12 ' + (new List<Id>{ i } == new List<String>{ s18 })); } catch (Exception e) { System.debug('l12 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l13 ' + (new List<Id>{ i }.equals(new List<String>{ s15 }))); } catch (Exception e) { System.debug('l13 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l14 ' + (new List<Id>{ i, i } == new List<String>{ bad })); } catch (Exception e) { System.debug('l14 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l15 ' + (new List<Id>{ i } == new List<String>{ bad, bad })); } catch (Exception e) { System.debug('l15 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l16 ' + (new List<Id>{ i, i } == new List<String>{ s18, bad })); } catch (Exception e) { System.debug('l16 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l17 ' + (new List<Id>{ i, i } == new List<String>{ zeros, bad })); } catch (Exception e) { System.debug('l17 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(new List<Id>{ i }, new List<String>{ s15 }); System.debug('a1 passes'); } catch (Exception e) { System.debug('a1 ' + e.getTypeName() + ': ' + e.getMessage()); }
