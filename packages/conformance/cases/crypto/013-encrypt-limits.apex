// The most data Crypto.encrypt and decrypt take, with keys made for this case.
Blob k256 = EncodingUtil.convertFromHex('000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f');
Blob iv = EncodingUtil.convertFromHex('a0a1a2a3a4a5a6a7a8a9aaabacadaeaf');
void enc(String alg, Blob key, Blob vector, Integer size) {
  try { System.debug('ok ' + Crypto.encrypt(alg, key, vector, Blob.valueOf('a'.repeat(size))).size()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
void dec(String alg, Blob key, Blob vector, Integer size) {
  try { System.debug('ok ' + Crypto.decrypt(alg, key, vector, Blob.valueOf('a'.repeat(size))).size()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
enc('AES256', k256, iv, 1048576);
enc('AES256', k256, iv, 1048577);
enc('AES256-GCM', k256, null, 1048576);
enc('AES256-GCM', k256, null, 1048577);
dec('AES256', k256, iv, 1048608);
dec('AES256', k256, iv, 1048609);
dec('AES256', k256, iv, 1048624);
dec('AES256-GCM', k256, null, 1048609);
dec('AES256-GCM', k256, null, 1048624);
