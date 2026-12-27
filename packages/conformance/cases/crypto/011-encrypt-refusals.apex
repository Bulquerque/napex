// What Crypto.encrypt and decrypt refuse with AES-CBC, with keys made for this case: names, key and IV lengths, damaged cipher text, null and which comes first.
Blob k128 = EncodingUtil.convertFromHex('000102030405060708090a0b0c0d0e0f');
Blob other = EncodingUtil.convertFromHex('0f0e0d0c0b0a09080706050403020100');
Blob iv = EncodingUtil.convertFromHex('a0a1a2a3a4a5a6a7a8a9aaabacadaeaf');
Blob data = Blob.valueOf('Napex encrypts this, two blocks and a bit.');
Blob empty = Blob.valueOf('');
Blob hidden = Crypto.encrypt('AES128', k128, iv, data);
void enc(String alg, Blob key, Blob vector, Blob text) {
  try { System.debug('ok ' + EncodingUtil.convertToHex(Crypto.encrypt(alg, key, vector, text))); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
void dec(String alg, Blob key, Blob vector, Blob text) {
  try { System.debug('ok ' + EncodingUtil.convertToHex(Crypto.decrypt(alg, key, vector, text))); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
System.debug('names');
for (String alg : new List<String>{ '', 'AES', 'AES999', 'AES128 ', 'AES-128', 'AES128-ECB', 'AES128-GCM', 'AES192-GCM', 'AES128_CBC' }) {
  enc(alg, k128, iv, data);
  dec(alg, k128, iv, hidden);
}
System.debug('key lengths');
for (Integer n : new List<Integer>{ 0, 15, 17, 24, 32 }) {
  Blob key = EncodingUtil.convertFromHex('00'.repeat(n));
  enc('AES128', key, iv, data);
  dec('AES128', key, iv, hidden);
}
enc('AES192', k128, iv, data);
dec('AES256-CBC', k128, iv, hidden);
System.debug('iv lengths');
for (Integer n : new List<Integer>{ 0, 1, 12, 15, 17, 32 }) {
  Blob vector = EncodingUtil.convertFromHex('00'.repeat(n));
  enc('AES128', k128, vector, data);
  dec('AES128', k128, vector, hidden);
}
System.debug('wrong key and iv');
dec('AES128', other, iv, hidden);
dec('AES128', k128, other, hidden);
System.debug('damaged cipher text');
dec('AES128', k128, iv, empty);
for (Integer n : new List<Integer>{ 1, 15, 16, 17, 32, 47 }) {
  dec('AES128', k128, iv, EncodingUtil.convertFromHex(EncodingUtil.convertToHex(hidden).left(2 * n)));
}
String hex = EncodingUtil.convertToHex(hidden);
dec('AES128', k128, iv, EncodingUtil.convertFromHex(hex.left(hex.length() - 2) + (hex.right(2) == '00' ? '01' : '00')));
dec('AES128', k128, iv, EncodingUtil.convertFromHex((hex.left(2) == '00' ? '01' : '00') + hex.substring(2)));
System.debug('null each alone');
enc(null, k128, iv, data);
enc('AES128', null, iv, data);
enc('AES128', k128, null, data);
enc('AES128', k128, iv, null);
dec(null, k128, iv, hidden);
dec('AES128', null, iv, hidden);
dec('AES128', k128, null, hidden);
dec('AES128', k128, iv, null);
System.debug('order');
Blob bad = Blob.valueOf('short');
enc('nope', bad, iv, data);
enc('nope', k128, bad, data);
enc('nope', null, iv, data);
enc('nope', k128, null, data);
enc('nope', k128, iv, null);
enc(null, bad, bad, data);
enc('AES128', bad, bad, data);
enc('AES128', bad, null, data);
enc('AES128', bad, iv, null);
enc('AES128', null, bad, data);
enc('AES128', k128, bad, null);
enc('AES128', k128, null, null);
dec('nope', bad, iv, hidden);
dec('nope', k128, bad, hidden);
dec('nope', null, iv, hidden);
dec('nope', k128, null, hidden);
dec('nope', k128, iv, null);
dec('AES128', bad, bad, hidden);
dec('AES128', bad, null, hidden);
dec('AES128', bad, iv, null);
dec('AES128', null, bad, hidden);
dec('AES128', k128, bad, null);
dec('AES128', k128, bad, bad);
dec('AES128', bad, iv, bad);
dec('AES128', k128, null, bad);
