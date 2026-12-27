// What the asserts make of an Id beside a value that is no text, and their message about a text read as an Id.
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
Object oBool = true;
Object oDate = Date.newInstance(2024, 1, 2);
Object oLongNum = 5L;
Object oDec = 1.5;
Object oList = new List<Id>{ i };
Object oRec = new Account(Id = i);
Object oEnum = LoggingLevel.DEBUG;
Object oBlob = Blob.valueOf('a');
Object oTime = Datetime.newInstance(2024, 1, 2);
Object oClock = Time.newInstance(1, 2, 3, 0);
Double d = 1.5;
Object oDouble = d;
Object oSet = new Set<String>{ 'a' };
Object oMap = new Map<String, Integer>();
Object oObjects = new List<Object>();
class Own {}
Object oOwn = new Own();
try { System.assertEquals(oId, oBool); System.debug('a0 passes'); } catch (Exception e) { System.debug('a0 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oBool, i); System.debug('r0 passes'); } catch (Exception e) { System.debug('r0 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oBool, oId); System.debug('n0 passes'); } catch (Exception e) { System.debug('n0 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, oDate); System.debug('a1 passes'); } catch (Exception e) { System.debug('a1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oDate, i); System.debug('r1 passes'); } catch (Exception e) { System.debug('r1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oDate, oId); System.debug('n1 passes'); } catch (Exception e) { System.debug('n1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, oLongNum); System.debug('a2 passes'); } catch (Exception e) { System.debug('a2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oLongNum, i); System.debug('r2 passes'); } catch (Exception e) { System.debug('r2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oLongNum, oId); System.debug('n2 passes'); } catch (Exception e) { System.debug('n2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, oDec); System.debug('a3 passes'); } catch (Exception e) { System.debug('a3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oDec, i); System.debug('r3 passes'); } catch (Exception e) { System.debug('r3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oDec, oId); System.debug('n3 passes'); } catch (Exception e) { System.debug('n3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, oList); System.debug('a4 passes'); } catch (Exception e) { System.debug('a4 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oList, i); System.debug('r4 passes'); } catch (Exception e) { System.debug('r4 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oList, oId); System.debug('n4 passes'); } catch (Exception e) { System.debug('n4 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, oRec); System.debug('a5 passes'); } catch (Exception e) { System.debug('a5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oRec, i); System.debug('r5 passes'); } catch (Exception e) { System.debug('r5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oRec, oId); System.debug('n5 passes'); } catch (Exception e) { System.debug('n5 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, oEnum); System.debug('a6 passes'); } catch (Exception e) { System.debug('a6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oEnum, i); System.debug('r6 passes'); } catch (Exception e) { System.debug('r6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oEnum, oId); System.debug('n6 passes'); } catch (Exception e) { System.debug('n6 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, oBlob); System.debug('a7 passes'); } catch (Exception e) { System.debug('a7 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oBlob, i); System.debug('r7 passes'); } catch (Exception e) { System.debug('r7 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oBlob, oId); System.debug('n7 passes'); } catch (Exception e) { System.debug('n7 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, oTime); System.debug('a8 passes'); } catch (Exception e) { System.debug('a8 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oTime, i); System.debug('r8 passes'); } catch (Exception e) { System.debug('r8 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oTime, oId); System.debug('n8 passes'); } catch (Exception e) { System.debug('n8 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, oClock); System.debug('a9 passes'); } catch (Exception e) { System.debug('a9 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oClock, i); System.debug('r9 passes'); } catch (Exception e) { System.debug('r9 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oClock, oId); System.debug('n9 passes'); } catch (Exception e) { System.debug('n9 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, oDouble); System.debug('a10 passes'); } catch (Exception e) { System.debug('a10 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oDouble, i); System.debug('r10 passes'); } catch (Exception e) { System.debug('r10 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oDouble, oId); System.debug('n10 passes'); } catch (Exception e) { System.debug('n10 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, oSet); System.debug('a11 passes'); } catch (Exception e) { System.debug('a11 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oSet, i); System.debug('r11 passes'); } catch (Exception e) { System.debug('r11 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oSet, oId); System.debug('n11 passes'); } catch (Exception e) { System.debug('n11 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, oMap); System.debug('a12 passes'); } catch (Exception e) { System.debug('a12 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oMap, i); System.debug('r12 passes'); } catch (Exception e) { System.debug('r12 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oMap, oId); System.debug('n12 passes'); } catch (Exception e) { System.debug('n12 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, oObjects); System.debug('a13 passes'); } catch (Exception e) { System.debug('a13 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oObjects, i); System.debug('r13 passes'); } catch (Exception e) { System.debug('r13 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oObjects, oId); System.debug('n13 passes'); } catch (Exception e) { System.debug('n13 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oId, oOwn); System.debug('a14 passes'); } catch (Exception e) { System.debug('a14 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertEquals(oOwn, i); System.debug('r14 passes'); } catch (Exception e) { System.debug('r14 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.assertNotEquals(oOwn, oId); System.debug('n14 passes'); } catch (Exception e) { System.debug('n14 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('q1 ' + (i.equals(oFive))); } catch (Exception e) { System.debug('q1 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('q2 ' + (i.equals(oId2))); } catch (Exception e) { System.debug('q2 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('q3 ' + (s15.equals(oId))); } catch (Exception e) { System.debug('q3 ' + e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug('q4 ' + (oText.equals(i))); } catch (Exception e) { System.debug('q4 ' + e.getTypeName() + ': ' + e.getMessage()); }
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
Object oBool = true;
Object oDate = Date.newInstance(2024, 1, 2);
Object oLongNum = 5L;
Object oDec = 1.5;
Object oList = new List<Id>{ i };
Object oRec = new Account(Id = i);
Object oEnum = LoggingLevel.DEBUG;
Object oBlob = Blob.valueOf('a');
Object oTime = Datetime.newInstance(2024, 1, 2);
Object oClock = Time.newInstance(1, 2, 3, 0);
Double d = 1.5;
Object oDouble = d;
Object oSet = new Set<String>{ 'a' };
Object oMap = new Map<String, Integer>();
Object oObjects = new List<Object>();
class Own {}
Object oOwn = new Own();
try { System.assertEquals(oId, '001000000000002', 'why'); System.debug('f1 passes'); } catch (Exception e) { System.debug('f1 ' + e.getTypeName() + ': ' + e.getMessage()); }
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
Object oBool = true;
Object oDate = Date.newInstance(2024, 1, 2);
Object oLongNum = 5L;
Object oDec = 1.5;
Object oList = new List<Id>{ i };
Object oRec = new Account(Id = i);
Object oEnum = LoggingLevel.DEBUG;
Object oBlob = Blob.valueOf('a');
Object oTime = Datetime.newInstance(2024, 1, 2);
Object oClock = Time.newInstance(1, 2, 3, 0);
Double d = 1.5;
Object oDouble = d;
Object oSet = new Set<String>{ 'a' };
Object oMap = new Map<String, Integer>();
Object oObjects = new List<Object>();
class Own {}
Object oOwn = new Own();
try { Assert.areEqual('001000000000002', i, 'why'); System.debug('f2 passes'); } catch (Exception e) { System.debug('f2 ' + e.getTypeName() + ': ' + e.getMessage()); }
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
Object oBool = true;
Object oDate = Date.newInstance(2024, 1, 2);
Object oLongNum = 5L;
Object oDec = 1.5;
Object oList = new List<Id>{ i };
Object oRec = new Account(Id = i);
Object oEnum = LoggingLevel.DEBUG;
Object oBlob = Blob.valueOf('a');
Object oTime = Datetime.newInstance(2024, 1, 2);
Object oClock = Time.newInstance(1, 2, 3, 0);
Double d = 1.5;
Object oDouble = d;
Object oSet = new Set<String>{ 'a' };
Object oMap = new Map<String, Integer>();
Object oObjects = new List<Object>();
class Own {}
Object oOwn = new Own();
try { System.assertNotEquals(s15, oId, 'why'); System.debug('f3 passes'); } catch (Exception e) { System.debug('f3 ' + e.getTypeName() + ': ' + e.getMessage()); }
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
Object oBool = true;
Object oDate = Date.newInstance(2024, 1, 2);
Object oLongNum = 5L;
Object oDec = 1.5;
Object oList = new List<Id>{ i };
Object oRec = new Account(Id = i);
Object oEnum = LoggingLevel.DEBUG;
Object oBlob = Blob.valueOf('a');
Object oTime = Datetime.newInstance(2024, 1, 2);
Object oClock = Time.newInstance(1, 2, 3, 0);
Double d = 1.5;
Object oDouble = d;
Object oSet = new Set<String>{ 'a' };
Object oMap = new Map<String, Integer>();
Object oObjects = new List<Object>();
class Own {}
Object oOwn = new Own();
try { Assert.areNotEqual(oId, oText, 'why'); System.debug('f4 passes'); } catch (Exception e) { System.debug('f4 ' + e.getTypeName() + ': ' + e.getMessage()); }
