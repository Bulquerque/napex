// variant: platform-cache
// What Platform Cache keeps of the transient fields of an object put into it.
Sb_CacheHolder held = new Sb_CacheHolder();
held.children.add(new Sb_CacheHolder());
Cache.Org.put('local.SbCache.holder', held);
Cache.Session.put('local.SbCache.holder', held);
Cache.Org.put('local.SbCache.holders', new List<Sb_CacheHolder>{ held });
System.debug('put ' + held.show());
System.debug('org ' + ((Sb_CacheHolder) Cache.Org.get('local.SbCache.holder')).show());
System.debug('session ' + ((Sb_CacheHolder) Cache.Session.get('local.SbCache.holder')).show());
System.debug('list ' + ((List<Sb_CacheHolder>) Cache.Org.get('local.SbCache.holders'))[0].show());
// next transaction
System.debug('org later ' + ((Sb_CacheHolder) Cache.Org.get('local.SbCache.holder')).show());
Cache.Org.remove('local.SbCache.holder');
Cache.Org.remove('local.SbCache.holders');
Cache.Session.remove('local.SbCache.holder');
