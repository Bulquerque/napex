// What assertEquals and assertNotEquals make of a List<Id> beside a List<String>, and of sets and maps, in both orders.
try { System.assertEquals(new List<Id>{ '001000000000001' }, new List<String>{ '001000000000001' }); System.debug('short eq passes'); } catch (Exception e) { System.debug('short eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertNotEquals(new List<Id>{ '001000000000001' }, new List<String>{ '001000000000001' }); System.debug('short ne passes'); } catch (Exception e) { System.debug('short ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertEquals(new List<String>{ '001000000000001' }, new List<Id>{ '001000000000001' }); System.debug('short back eq passes'); } catch (Exception e) { System.debug('short back eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertNotEquals(new List<String>{ '001000000000001' }, new List<Id>{ '001000000000001' }); System.debug('short back ne passes'); } catch (Exception e) { System.debug('short back ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertEquals(new List<Id>{ '001000000000001' }, new List<String>{ '001000000000001AAA' }); System.debug('long eq passes'); } catch (Exception e) { System.debug('long eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertNotEquals(new List<Id>{ '001000000000001' }, new List<String>{ '001000000000001AAA' }); System.debug('long ne passes'); } catch (Exception e) { System.debug('long ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertEquals(new List<String>{ '001000000000001AAA' }, new List<Id>{ '001000000000001' }); System.debug('long back eq passes'); } catch (Exception e) { System.debug('long back eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertNotEquals(new List<String>{ '001000000000001AAA' }, new List<Id>{ '001000000000001' }); System.debug('long back ne passes'); } catch (Exception e) { System.debug('long back ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertEquals(new List<Id>{ '001000000000001' }, new List<String>{ 'x' }); System.debug('bad eq passes'); } catch (Exception e) { System.debug('bad eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertNotEquals(new List<Id>{ '001000000000001' }, new List<String>{ 'x' }); System.debug('bad ne passes'); } catch (Exception e) { System.debug('bad ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertEquals(new List<String>{ 'x' }, new List<Id>{ '001000000000001' }); System.debug('bad back eq passes'); } catch (Exception e) { System.debug('bad back eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertNotEquals(new List<String>{ 'x' }, new List<Id>{ '001000000000001' }); System.debug('bad back ne passes'); } catch (Exception e) { System.debug('bad back ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertEquals(new List<Id>{ '001000000000001' }, new List<String>{ '' }); System.debug('empty eq passes'); } catch (Exception e) { System.debug('empty eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertNotEquals(new List<Id>{ '001000000000001' }, new List<String>{ '' }); System.debug('empty ne passes'); } catch (Exception e) { System.debug('empty ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertEquals(new List<String>{ '' }, new List<Id>{ '001000000000001' }); System.debug('empty back eq passes'); } catch (Exception e) { System.debug('empty back eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertNotEquals(new List<String>{ '' }, new List<Id>{ '001000000000001' }); System.debug('empty back ne passes'); } catch (Exception e) { System.debug('empty back ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertEquals(new List<Id>{ '001000000000001' }, new List<String>{ null }); System.debug('null eq passes'); } catch (Exception e) { System.debug('null eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertNotEquals(new List<Id>{ '001000000000001' }, new List<String>{ null }); System.debug('null ne passes'); } catch (Exception e) { System.debug('null ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertEquals(new List<String>{ null }, new List<Id>{ '001000000000001' }); System.debug('null back eq passes'); } catch (Exception e) { System.debug('null back eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertNotEquals(new List<String>{ null }, new List<Id>{ '001000000000001' }); System.debug('null back ne passes'); } catch (Exception e) { System.debug('null back ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertEquals(new List<Id>{ '001000000000001' }, new List<String>{ 'x', 'x' }); System.debug('sizes eq passes'); } catch (Exception e) { System.debug('sizes eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertNotEquals(new List<Id>{ '001000000000001' }, new List<String>{ 'x', 'x' }); System.debug('sizes ne passes'); } catch (Exception e) { System.debug('sizes ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertEquals((Object) new Set<Id>{ '001000000000001' }, (Object) new Set<String>{ 'x' }); System.debug('set eq passes'); } catch (Exception e) { System.debug('set eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertNotEquals((Object) new Set<Id>{ '001000000000001' }, (Object) new Set<String>{ 'x' }); System.debug('set ne passes'); } catch (Exception e) { System.debug('set ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertEquals((Object) new Set<String>{ 'x' }, (Object) new Set<Id>{ '001000000000001' }); System.debug('set back eq passes'); } catch (Exception e) { System.debug('set back eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertNotEquals((Object) new Set<String>{ 'x' }, (Object) new Set<Id>{ '001000000000001' }); System.debug('set back ne passes'); } catch (Exception e) { System.debug('set back ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertEquals((Object) new Set<Id>{ '001000000000001' }, (Object) new Set<String>{ '001000000000001AAA' }); System.debug('set long eq passes'); } catch (Exception e) { System.debug('set long eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertNotEquals((Object) new Set<Id>{ '001000000000001' }, (Object) new Set<String>{ '001000000000001AAA' }); System.debug('set long ne passes'); } catch (Exception e) { System.debug('set long ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertEquals(new Map<String, Id>{ 'a' => '001000000000001' }, new Map<String, String>{ 'a' => 'x' }); System.debug('map eq passes'); } catch (Exception e) { System.debug('map eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertNotEquals(new Map<String, Id>{ 'a' => '001000000000001' }, new Map<String, String>{ 'a' => 'x' }); System.debug('map ne passes'); } catch (Exception e) { System.debug('map ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertEquals(new Map<String, String>{ 'a' => 'x' }, new Map<String, Id>{ 'a' => '001000000000001' }); System.debug('map back eq passes'); } catch (Exception e) { System.debug('map back eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertNotEquals(new Map<String, String>{ 'a' => 'x' }, new Map<String, Id>{ 'a' => '001000000000001' }); System.debug('map back ne passes'); } catch (Exception e) { System.debug('map back ne ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertEquals(new Map<String, Id>{ 'a' => '001000000000001' }, new Map<String, String>{ 'a' => '001000000000001AAA' }); System.debug('map long eq passes'); } catch (Exception e) { System.debug('map long eq ' + e.getTypeName() + ': ' + e.getMessage()); }
// next transaction
try { System.assertNotEquals(new Map<String, Id>{ 'a' => '001000000000001' }, new Map<String, String>{ 'a' => '001000000000001AAA' }); System.debug('map long ne passes'); } catch (Exception e) { System.debug('map long ne ' + e.getTypeName() + ': ' + e.getMessage()); }
