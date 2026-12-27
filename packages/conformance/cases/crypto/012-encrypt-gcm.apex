// Crypto.encrypt and decrypt with AES256-GCM, with keys made for this case: the shape of the cipher text, what the IV argument takes and what is refused.
Blob k256 = EncodingUtil.convertFromHex('000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f');
Blob other = EncodingUtil.convertFromHex('1f1e1d1c1b1a191817161514131211100f0e0d0c0b0a09080706050403020100');
Blob k128 = EncodingUtil.convertFromHex('000102030405060708090a0b0c0d0e0f');
Blob iv12 = EncodingUtil.convertFromHex('a0a1a2a3a4a5a6a7a8a9aaab');
Blob iv16 = EncodingUtil.convertFromHex('a0a1a2a3a4a5a6a7a8a9aaabacadaeaf');
Blob data = Blob.valueOf('secret');
Blob empty = Blob.valueOf('');
void enc(String alg, Blob key, Blob vector, Blob text) {
  try {
    Blob out = Crypto.encrypt(alg, key, vector, text);
    System.debug('ok ' + out.size() + ' ' + EncodingUtil.convertToHex(out).left(2));
  } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
void dec(String alg, Blob key, Blob vector, Blob text) {
  try { System.debug('ok ' + EncodingUtil.convertToHex(Crypto.decrypt(alg, key, vector, text))); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
enc('AES256-GCM', k256, null, empty);
enc('AES256-GCM', k256, null, data);
enc('AES256-GCM', k256, null, Blob.valueOf('0123456789abcdef'));
Blob hidden = Crypto.encrypt('AES256-GCM', k256, null, data);
System.debug(hidden == Crypto.encrypt('AES256-GCM', k256, null, data));
System.debug(Crypto.decrypt('AES256-GCM', k256, null, hidden).toString());
System.debug('[' + Crypto.decrypt('AES256-GCM', k256, null, Crypto.encrypt('AES256-GCM', k256, null, empty)).toString() + ']');
System.debug('names');
for (String alg : new List<String>{ 'aes256-gcm', 'AES256-gcm', 'Aes256-Gcm', 'aes256', 'AES256GCM' }) {
  enc(alg, k256, null, data);
  dec(alg, k256, null, hidden);
}
System.debug('iv');
enc('AES256-GCM', k256, iv12, data);
enc('AES256-GCM', k256, iv16, data);
enc('AES256-GCM', k256, empty, data);
dec('AES256-GCM', k256, iv12, hidden);
dec('AES256-GCM', k256, iv16, hidden);
dec('AES256-GCM', k256, empty, hidden);
System.debug('key');
enc('AES256-GCM', k128, null, data);
enc('AES256-GCM', empty, null, data);
dec('AES256-GCM', k128, null, hidden);
dec('AES256-GCM', other, null, hidden);
System.debug('damaged cipher text');
String hex = EncodingUtil.convertToHex(hidden);
dec('AES256-GCM', k256, null, empty);
for (Integer n : new List<Integer>{ 1, 2, 12, 13, 14, 27, 28, 29, 34 }) {
  dec('AES256-GCM', k256, null, EncodingUtil.convertFromHex(hex.left(2 * n)));
}
dec('AES256-GCM', k256, null, EncodingUtil.convertFromHex(hex.left(hex.length() - 2) + (hex.right(2) == '00' ? '01' : '00')));
for (String length : new List<String>{ '00', '0b', '0d', '10', 'ff' }) {
  System.debug(length);
  dec('AES256-GCM', k256, null, EncodingUtil.convertFromHex(length + hex.substring(2)));
}
dec('AES256-GCM', k256, null, EncodingUtil.convertFromHex(hex + '00'));
System.debug('null and order');
enc(null, k256, null, data);
enc('AES256-GCM', null, null, data);
enc('AES256-GCM', k256, null, null);
dec(null, k256, null, hidden);
dec('AES256-GCM', null, null, hidden);
dec('AES256-GCM', k256, null, null);
enc('AES256-GCM', k128, iv12, data);
enc('AES256-GCM', k128, null, null);
enc('AES256-GCM', k256, iv12, null);
enc('AES256-GCM', null, iv12, data);
dec('AES256-GCM', k128, iv12, hidden);
dec('AES256-GCM', k128, null, empty);
dec('AES256-GCM', k256, iv12, empty);
dec('AES256-GCM', k128, null, null);
dec('AES256-GCM', k256, iv12, null);
dec('AES256-GCM', null, iv12, hidden);
