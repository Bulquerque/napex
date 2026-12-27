// Which check of Crypto.encrypt and decrypt comes first, and which names count as GCM, with keys made for this case.
Blob k256 = EncodingUtil.convertFromHex('000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f');
Blob k128 = EncodingUtil.convertFromHex('000102030405060708090a0b0c0d0e0f');
Blob iv12 = EncodingUtil.convertFromHex('a0a1a2a3a4a5a6a7a8a9aaab');
Blob iv16 = EncodingUtil.convertFromHex('a0a1a2a3a4a5a6a7a8a9aaabacadaeaf');
Blob data = Blob.valueOf('secret');
Blob empty = Blob.valueOf('');
void enc(String alg, Blob key, Blob vector, Blob text) {
  try { System.debug('ok ' + Crypto.encrypt(alg, key, vector, text).size()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
void dec(String alg, Blob key, Blob vector, Blob text) {
  try { System.debug('ok ' + Crypto.decrypt(alg, key, vector, text).size()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
for (String alg : new List<String>{ 'AES128-GCM', 'AES192-GCM', 'aes256-gcm', 'AES256-GCM ', 'AES256-GCMx', 'AES256_GCM', 'AES256GCM', 'nope-GCM', 'GCM', 'gcm', '' }) {
  System.debug(alg);
  enc(alg, k256, null, data);
  enc(alg, k256, iv12, data);
  dec(alg, k256, null, data);
  dec(alg, k256, iv12, data);
}
System.debug('too much data');
Blob big = Blob.valueOf('a'.repeat(1048577));
Blob bigger = Blob.valueOf('a'.repeat(1048609));
enc('nope', k256, iv16, big);
enc('AES256', k128, iv16, big);
enc('AES256', k256, iv12, big);
enc('AES256-GCM', k256, iv12, big);
enc('AES256-GCM', k128, null, big);
dec('nope', k256, iv16, bigger);
dec('AES256', k128, iv16, bigger);
dec('AES256', k256, iv12, bigger);
dec('AES256-GCM', k256, iv12, bigger);
dec('AES256-GCM', k128, null, bigger);
String body = 'a'.repeat(1048609);
Blob headed = EncodingUtil.convertFromHex('0c' + EncodingUtil.convertToHex(Blob.valueOf(body)));
System.debug(headed.size());
dec('AES256-GCM', k256, null, headed);
dec('AES256-GCM', k128, null, headed);
System.debug('GCM header, key and length');
Blob shortText = EncodingUtil.convertFromHex('0c000102030405060708090a0b0c0d');
dec('AES256-GCM', k128, null, shortText);
dec('AES256-GCM', k128, null, EncodingUtil.convertFromHex('0b' + '00'.repeat(40)));
dec('AES256-GCM', k128, null, EncodingUtil.convertFromHex('0c' + '00'.repeat(40)));
System.debug('GCM names after the header');
Blob headedZeros = EncodingUtil.convertFromHex('0c' + '00'.repeat(40));
for (String alg : new List<String>{ 'AES128-GCM', 'aes256-gcm', 'GCM', 'nope-GCM' }) {
  dec(alg, k256, null, headedZeros);
  dec(alg, k128, null, headedZeros);
}
