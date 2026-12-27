// What ==, equals and collections make of a text that is no Id beside an Id, by the types behind the two.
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
try { System.debug('1 ' + (i == bad)); } catch (Exception e) { System.debug('1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('2 ' + (bad == i)); } catch (Exception e) { System.debug('2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('3 ' + (i != bad)); } catch (Exception e) { System.debug('3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('4 ' + (i == 'x')); } catch (Exception e) { System.debug('4 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('5 ' + (i == none)); } catch (Exception e) { System.debug('5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('6 ' + (i == zeros)); } catch (Exception e) { System.debug('6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('7 ' + (i == wrong)); } catch (Exception e) { System.debug('7 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('8 ' + (oId == bad)); } catch (Exception e) { System.debug('8 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('9 ' + (bad == oId)); } catch (Exception e) { System.debug('9 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('10 ' + (oId != bad)); } catch (Exception e) { System.debug('10 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('11 ' + (oId == none)); } catch (Exception e) { System.debug('11 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('12 ' + (oId == zeros)); } catch (Exception e) { System.debug('12 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('13 ' + (oId == oBad)); } catch (Exception e) { System.debug('13 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('14 ' + (oBad == oId)); } catch (Exception e) { System.debug('14 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('15 ' + (oId != oBad)); } catch (Exception e) { System.debug('15 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('16 ' + (oId == oNone)); } catch (Exception e) { System.debug('16 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('17 ' + (i == oBad)); } catch (Exception e) { System.debug('17 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('18 ' + (oBad == i)); } catch (Exception e) { System.debug('18 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('19 ' + (oBad != i)); } catch (Exception e) { System.debug('19 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('20 ' + (nid == bad)); } catch (Exception e) { System.debug('20 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('21 ' + (bad == nid)); } catch (Exception e) { System.debug('21 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('22 ' + (nil == i)); } catch (Exception e) { System.debug('22 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('23 ' + (i == nil)); } catch (Exception e) { System.debug('23 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('24 ' + (oNil == i)); } catch (Exception e) { System.debug('24 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('25 ' + (oId == oFive)); } catch (Exception e) { System.debug('25 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('26 ' + (i == oFive)); } catch (Exception e) { System.debug('26 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('27 ' + (oFive == i)); } catch (Exception e) { System.debug('27 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('28 ' + (oText == oLong)); } catch (Exception e) { System.debug('28 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('29 ' + (oText == oBad)); } catch (Exception e) { System.debug('29 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('31 ' + (oId == oId2)); } catch (Exception e) { System.debug('31 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('32 ' + (bad.toUpperCase() == oId)); } catch (Exception e) { System.debug('32 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e1 ' + (i.equals(bad))); } catch (Exception e) { System.debug('e1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e2 ' + (bad.equals(i))); } catch (Exception e) { System.debug('e2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e3 ' + (oId.equals(bad))); } catch (Exception e) { System.debug('e3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e4 ' + (bad.equals(oId))); } catch (Exception e) { System.debug('e4 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e5 ' + (oBad.equals(oId))); } catch (Exception e) { System.debug('e5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e6 ' + (oId.equals(oBad))); } catch (Exception e) { System.debug('e6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e7 ' + (i.equals(oBad))); } catch (Exception e) { System.debug('e7 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e8 ' + (i.equals(none))); } catch (Exception e) { System.debug('e8 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e9 ' + (i.equals(zeros))); } catch (Exception e) { System.debug('e9 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e10 ' + (i.equals(nil))); } catch (Exception e) { System.debug('e10 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e11 ' + (oId.equals(oFive))); } catch (Exception e) { System.debug('e11 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('e12 ' + (s18.equals(oId))); } catch (Exception e) { System.debug('e12 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s1 ' + (System.equals(i, bad))); } catch (Exception e) { System.debug('s1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s2 ' + (System.equals(bad, i))); } catch (Exception e) { System.debug('s2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s3 ' + (System.equals(oId, oBad))); } catch (Exception e) { System.debug('s3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s4 ' + (System.equals(oBad, oId))); } catch (Exception e) { System.debug('s4 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s5 ' + (System.equals(oId, none))); } catch (Exception e) { System.debug('s5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s6 ' + (System.equals(oText, oLong))); } catch (Exception e) { System.debug('s6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s7 ' + (System.equals(s15, s18))); } catch (Exception e) { System.debug('s7 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('s8 ' + (System.equals(oId, oNil))); } catch (Exception e) { System.debug('s8 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('c1 ' + (new List<Id>{ i }.contains(bad))); } catch (Exception e) { System.debug('c1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('c2 ' + (new List<Id>{ i }.indexOf(bad))); } catch (Exception e) { System.debug('c2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('c3 ' + (new List<Object>{ oId }.contains(bad))); } catch (Exception e) { System.debug('c3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('c4 ' + (new List<Object>{ oBad }.contains(oId))); } catch (Exception e) { System.debug('c4 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('c5 ' + (new List<String>{ bad }.contains(i))); } catch (Exception e) { System.debug('c5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('c6 ' + (new Set<Id>{ i }.contains(bad))); } catch (Exception e) { System.debug('c6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('c7 ' + (new Set<Object>{ oId }.contains(bad))); } catch (Exception e) { System.debug('c7 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('c8 ' + (new Set<Object>{ oBad }.contains(oId))); } catch (Exception e) { System.debug('c8 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('c9 ' + (new Set<String>{ bad }.contains(i))); } catch (Exception e) { System.debug('c9 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m1 ' + (new Map<Id, String>{ i => 'a' }.containsKey(bad))); } catch (Exception e) { System.debug('m1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m2 ' + (new Map<Id, String>{ i => 'a' }.get(bad))); } catch (Exception e) { System.debug('m2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('m3 ' + (new Map<Object, String>{ oId => 'a' }.containsKey(oBad))); } catch (Exception e) { System.debug('m3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l1 ' + (new List<Object>{ oId } == new List<Object>{ oBad })); } catch (Exception e) { System.debug('l1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l2 ' + (new List<Object>{ oBad }.equals(new List<Object>{ oId }))); } catch (Exception e) { System.debug('l2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l3 ' + (new List<Id>{ i } == new List<String>{ bad })); } catch (Exception e) { System.debug('l3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('l4 ' + (new Set<Object>{ oId } == new Set<Object>{ oBad })); } catch (Exception e) { System.debug('l4 ' + e.getTypeName() + ': ' + e.getMessage()); }
