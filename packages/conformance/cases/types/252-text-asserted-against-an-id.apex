// What the asserts make of a text beside an Id, by the types behind the two, and what they say when they fail.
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
try { System.assertEquals(i, bad); System.debug('a1 passes'); } catch (Exception e) { System.debug('a1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(i, bad); System.debug('n1 passes'); } catch (Exception e) { System.debug('n1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areEqual(i, bad); System.debug('e1 passes'); } catch (Exception e) { System.debug('e1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areNotEqual(i, bad); System.debug('u1 passes'); } catch (Exception e) { System.debug('u1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(bad, i); System.debug('a2 passes'); } catch (Exception e) { System.debug('a2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(bad, i); System.debug('n2 passes'); } catch (Exception e) { System.debug('n2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areEqual(bad, i); System.debug('e2 passes'); } catch (Exception e) { System.debug('e2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areNotEqual(bad, i); System.debug('u2 passes'); } catch (Exception e) { System.debug('u2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, bad); System.debug('a3 passes'); } catch (Exception e) { System.debug('a3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oId, bad); System.debug('n3 passes'); } catch (Exception e) { System.debug('n3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areEqual(oId, bad); System.debug('e3 passes'); } catch (Exception e) { System.debug('e3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areNotEqual(oId, bad); System.debug('u3 passes'); } catch (Exception e) { System.debug('u3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(bad, oId); System.debug('a4 passes'); } catch (Exception e) { System.debug('a4 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(bad, oId); System.debug('n4 passes'); } catch (Exception e) { System.debug('n4 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areEqual(bad, oId); System.debug('e4 passes'); } catch (Exception e) { System.debug('e4 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areNotEqual(bad, oId); System.debug('u4 passes'); } catch (Exception e) { System.debug('u4 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, oBad); System.debug('a5 passes'); } catch (Exception e) { System.debug('a5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oId, oBad); System.debug('n5 passes'); } catch (Exception e) { System.debug('n5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areEqual(oId, oBad); System.debug('e5 passes'); } catch (Exception e) { System.debug('e5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areNotEqual(oId, oBad); System.debug('u5 passes'); } catch (Exception e) { System.debug('u5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oBad, oId); System.debug('a6 passes'); } catch (Exception e) { System.debug('a6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oBad, oId); System.debug('n6 passes'); } catch (Exception e) { System.debug('n6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areEqual(oBad, oId); System.debug('e6 passes'); } catch (Exception e) { System.debug('e6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areNotEqual(oBad, oId); System.debug('u6 passes'); } catch (Exception e) { System.debug('u6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(i, oBad); System.debug('a7 passes'); } catch (Exception e) { System.debug('a7 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(i, oBad); System.debug('n7 passes'); } catch (Exception e) { System.debug('n7 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areEqual(i, oBad); System.debug('e7 passes'); } catch (Exception e) { System.debug('e7 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areNotEqual(i, oBad); System.debug('u7 passes'); } catch (Exception e) { System.debug('u7 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oBad, i); System.debug('a8 passes'); } catch (Exception e) { System.debug('a8 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oBad, i); System.debug('n8 passes'); } catch (Exception e) { System.debug('n8 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areEqual(oBad, i); System.debug('e8 passes'); } catch (Exception e) { System.debug('e8 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areNotEqual(oBad, i); System.debug('u8 passes'); } catch (Exception e) { System.debug('u8 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(none, oId); System.debug('a9 passes'); } catch (Exception e) { System.debug('a9 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(none, oId); System.debug('n9 passes'); } catch (Exception e) { System.debug('n9 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areEqual(none, oId); System.debug('e9 passes'); } catch (Exception e) { System.debug('e9 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areNotEqual(none, oId); System.debug('u9 passes'); } catch (Exception e) { System.debug('u9 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, none); System.debug('a10 passes'); } catch (Exception e) { System.debug('a10 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oId, none); System.debug('n10 passes'); } catch (Exception e) { System.debug('n10 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areEqual(oId, none); System.debug('e10 passes'); } catch (Exception e) { System.debug('e10 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areNotEqual(oId, none); System.debug('u10 passes'); } catch (Exception e) { System.debug('u10 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(zeros, i); System.debug('a11 passes'); } catch (Exception e) { System.debug('a11 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(zeros, i); System.debug('n11 passes'); } catch (Exception e) { System.debug('n11 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areEqual(zeros, i); System.debug('e11 passes'); } catch (Exception e) { System.debug('e11 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areNotEqual(zeros, i); System.debug('u11 passes'); } catch (Exception e) { System.debug('u11 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, zeros); System.debug('a12 passes'); } catch (Exception e) { System.debug('a12 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oId, zeros); System.debug('n12 passes'); } catch (Exception e) { System.debug('n12 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areEqual(oId, zeros); System.debug('e12 passes'); } catch (Exception e) { System.debug('e12 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { Assert.areNotEqual(oId, zeros); System.debug('u12 passes'); } catch (Exception e) { System.debug('u12 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(oId, s18); System.debug('a14 passes'); } catch (Exception e) { System.debug('a14 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(oId, s18); System.debug('n14 passes'); } catch (Exception e) { System.debug('n14 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(s18, oId); System.debug('a15 passes'); } catch (Exception e) { System.debug('a15 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(s18, oId); System.debug('n15 passes'); } catch (Exception e) { System.debug('n15 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(oId, s15); System.debug('a16 passes'); } catch (Exception e) { System.debug('a16 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(oId, s15); System.debug('n16 passes'); } catch (Exception e) { System.debug('n16 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(i, oLong); System.debug('a17 passes'); } catch (Exception e) { System.debug('a17 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(i, oLong); System.debug('n17 passes'); } catch (Exception e) { System.debug('n17 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(oText, i); System.debug('a18 passes'); } catch (Exception e) { System.debug('a18 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(oText, i); System.debug('n18 passes'); } catch (Exception e) { System.debug('n18 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(oText, oId); System.debug('a19 passes'); } catch (Exception e) { System.debug('a19 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(oText, oId); System.debug('n19 passes'); } catch (Exception e) { System.debug('n19 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(oText, s18); System.debug('a20 passes'); } catch (Exception e) { System.debug('a20 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(oText, s18); System.debug('n20 passes'); } catch (Exception e) { System.debug('n20 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(s18, oText); System.debug('a21 passes'); } catch (Exception e) { System.debug('a21 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(s18, oText); System.debug('n21 passes'); } catch (Exception e) { System.debug('n21 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(oText, oLong); System.debug('a22 passes'); } catch (Exception e) { System.debug('a22 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(oText, oLong); System.debug('n22 passes'); } catch (Exception e) { System.debug('n22 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(s15, s18); System.debug('a23 passes'); } catch (Exception e) { System.debug('a23 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(s15, s18); System.debug('n23 passes'); } catch (Exception e) { System.debug('n23 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(oId, oId2); System.debug('a24 passes'); } catch (Exception e) { System.debug('a24 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(oId, oId2); System.debug('n24 passes'); } catch (Exception e) { System.debug('n24 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(oId, wrong); System.debug('a13 passes'); } catch (Exception e) { System.debug('a13 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(oId, wrong); System.debug('n13 passes'); } catch (Exception e) { System.debug('n13 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(oId, '001000000000002'); System.debug('a25 passes'); } catch (Exception e) { System.debug('a25 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(oId, '001000000000002'); System.debug('n25 passes'); } catch (Exception e) { System.debug('n25 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals('001000000000002', i); System.debug('a26 passes'); } catch (Exception e) { System.debug('a26 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals('001000000000002', i); System.debug('n26 passes'); } catch (Exception e) { System.debug('n26 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(oText, '001000000000002'); System.debug('a27 passes'); } catch (Exception e) { System.debug('a27 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(oText, '001000000000002'); System.debug('n27 passes'); } catch (Exception e) { System.debug('n27 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(null, oId); System.debug('a28 passes'); } catch (Exception e) { System.debug('a28 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(null, oId); System.debug('n28 passes'); } catch (Exception e) { System.debug('n28 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(oId, null); System.debug('a29 passes'); } catch (Exception e) { System.debug('a29 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(oId, null); System.debug('n29 passes'); } catch (Exception e) { System.debug('n29 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(nid, bad); System.debug('a30 passes'); } catch (Exception e) { System.debug('a30 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(nid, bad); System.debug('n30 passes'); } catch (Exception e) { System.debug('n30 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(bad, nid); System.debug('a31 passes'); } catch (Exception e) { System.debug('a31 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(bad, nid); System.debug('n31 passes'); } catch (Exception e) { System.debug('n31 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(oId, oFive); System.debug('a32 passes'); } catch (Exception e) { System.debug('a32 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(oId, oFive); System.debug('n32 passes'); } catch (Exception e) { System.debug('n32 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(oFive, i); System.debug('a33 passes'); } catch (Exception e) { System.debug('a33 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(oFive, i); System.debug('n33 passes'); } catch (Exception e) { System.debug('n33 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(nil, i); System.debug('a34 passes'); } catch (Exception e) { System.debug('a34 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertNotEquals(nil, i); System.debug('n34 passes'); } catch (Exception e) { System.debug('n34 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { System.assertEquals(bad, oId, 'why'); System.debug('m1 passes'); } catch (Exception e) { System.debug('m1 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { Assert.areEqual(oBad, oId, 'why'); System.debug('m2 passes'); } catch (Exception e) { System.debug('m2 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { Assert.areEqual(oId, s18); System.debug('e14 passes'); } catch (Exception e) { System.debug('e14 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { Assert.areNotEqual(oId, s18); System.debug('u14 passes'); } catch (Exception e) { System.debug('u14 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { Assert.areEqual(oText, i); System.debug('e18 passes'); } catch (Exception e) { System.debug('e18 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { Assert.areNotEqual(oText, i); System.debug('u18 passes'); } catch (Exception e) { System.debug('u18 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { Assert.areEqual(oText, s18); System.debug('e20 passes'); } catch (Exception e) { System.debug('e20 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { Assert.areNotEqual(oText, s18); System.debug('u20 passes'); } catch (Exception e) { System.debug('u20 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { Assert.areEqual(s15, s18); System.debug('e23 passes'); } catch (Exception e) { System.debug('e23 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { Assert.areNotEqual(s15, s18); System.debug('u23 passes'); } catch (Exception e) { System.debug('u23 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { Assert.areEqual(oId, '001000000000002'); System.debug('e25 passes'); } catch (Exception e) { System.debug('e25 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { Assert.areNotEqual(oId, '001000000000002'); System.debug('u25 passes'); } catch (Exception e) { System.debug('u25 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { Assert.areEqual(null, oId); System.debug('e28 passes'); } catch (Exception e) { System.debug('e28 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { Assert.areNotEqual(null, oId); System.debug('u28 passes'); } catch (Exception e) { System.debug('u28 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { Assert.areEqual(nid, bad); System.debug('e30 passes'); } catch (Exception e) { System.debug('e30 ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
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
try { Assert.areNotEqual(nid, bad); System.debug('u30 passes'); } catch (Exception e) { System.debug('u30 ' + e.getTypeName() + ': ' + e.getMessage()); }
