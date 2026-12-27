// variant: platform-cache
// A value over 100 KB once compressed is refused, whatever its length in characters, and the value held under its key stays.
List<String> parts = new List<String>();
for (Integer i = 0; i < 1700; i++) parts.add(EncodingUtil.base64Encode(Crypto.generateDigest('SHA-512', Blob.valueOf('v' + i))).substring(0, 86));
String text = String.join(parts, '');
Cache.OrgPartition o = Cache.Org.getPartition('local.SbCache');
Cache.SessionPartition s = Cache.Session.getPartition('local.SbCache');
o.put('item', 'x'.repeat(300000));
System.debug('300,000 characters that compress: ' + ((String) o.get('item')).length());
o.put('item', text.left(135000));
System.debug('135,000 that do not: ' + ((String) o.get('item')).length());
for (Integer size : new List<Integer>{ 136000, 146000 }) {
    try { o.put('item', text.left(size)); System.debug('org took ' + size); }
    catch (Cache.ItemSizeLimitExceededException e) { System.debug('org ' + size + ' ' + e.getTypeName() + ' ' + e.getMessage()); }
    try { s.put('item', text.left(size)); System.debug('session took ' + size); }
    catch (Cache.CacheException e) { System.debug('session ' + size + ' ' + e.getTypeName() + ' ' + e.getMessage()); }
}
System.debug('still held: ' + ((String) o.get('item')).length() + ', ' + s.get('item'));
o.remove('item');
