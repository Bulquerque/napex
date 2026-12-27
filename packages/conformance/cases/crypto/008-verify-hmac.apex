// Crypto.verifyHMAC: each algorithm name, true and false, an empty key and null.
Blob data = Blob.valueOf('Napex signs this');
Blob key = Blob.valueOf('a key made for this case');
Blob empty = Blob.valueOf('');
for (String alg : new List<String>{ 'hmacMD5', 'hmacSHA1', 'hmacSHA256', 'hmacSHA384', 'hmacSHA512', 'HMACSHA512', 'hmacsha256', 'hmac-SHA256', 'hmacSHA-256', 'hmac-SHA-256', 'hmacSHA224', 'hmacSHA3-256' }) {
  System.debug(alg);
  try {
    Blob mac = Crypto.generateMac(alg, data, key);
    System.debug(Crypto.verifyHMAC(alg, data, key, mac));
    System.debug(Crypto.verifyHMAC(alg, Blob.valueOf('other data'), key, mac));
    System.debug(Crypto.verifyHMAC(alg, data, Blob.valueOf('other key'), mac));
  } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
Blob mac = Crypto.generateMac('hmacSHA256', data, key);
String hex = EncodingUtil.convertToHex(mac);
try { System.debug(Crypto.verifyHMac('hmacSHA256', data, key, mac)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verifyHMAC('hmacSHA256', data, key, EncodingUtil.convertFromHex(hex.left(62)))); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verifyHMAC('hmacSHA256', data, key, EncodingUtil.convertFromHex(hex + '00'))); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verifyHMAC('hmacSHA256', data, key, empty)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verifyHMAC('hmacSHA256', empty, key, Crypto.generateMac('hmacSHA256', empty, key))); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
Blob big = Blob.valueOf('k'.repeat(5000));
try { System.debug(Crypto.verifyHMAC('hmacSHA256', data, big, mac)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(EncodingUtil.base64Encode(Crypto.generateMac('hmacSHA256', data, big))); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verifyHMAC('hmacSHA256', data, empty, mac)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
for (Integer size : new List<Integer>{ 4095, 4096, 4097 }) {
  System.debug(size);
  try { System.debug(Crypto.generateMac('hmacSHA256', data, Blob.valueOf('k'.repeat(size))).size()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
try { System.debug(Crypto.verifyHMAC('nope', data, big, mac)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
for (String alg : new List<String>{ 'SHA256', 'nope', '' }) {
  System.debug(alg);
  try { System.debug(Crypto.verifyHMAC(alg, data, key, mac)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
try { System.debug(Crypto.verifyHMAC('nope', data, empty, mac)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
String noAlg = null;
Blob none = null;
try { System.debug(Crypto.verifyHMAC(noAlg, data, key, mac)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verifyHMAC('hmacSHA256', none, key, mac)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verifyHMAC('hmacSHA256', data, none, mac)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verifyHMAC('hmacSHA256', data, key, none)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verifyHMAC('nope', data, key, none)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
