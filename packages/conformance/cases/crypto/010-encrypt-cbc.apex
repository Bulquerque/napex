// Crypto.encrypt and decrypt with AES-CBC and the caller's IV, with keys made for this case: cipher bytes, algorithm names and letter case.
Blob k128 = EncodingUtil.convertFromHex('000102030405060708090a0b0c0d0e0f');
Blob k192 = EncodingUtil.convertFromHex('000102030405060708090a0b0c0d0e0f1011121314151617');
Blob k256 = EncodingUtil.convertFromHex('000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f');
Blob iv = EncodingUtil.convertFromHex('a0a1a2a3a4a5a6a7a8a9aaabacadaeaf');
for (String data : new List<String>{ '', 'secret', '0123456789abcdef', 'Napex encrypts this, two blocks and a bit.' }) {
  System.debug(EncodingUtil.convertToHex(Crypto.encrypt('AES128', k128, iv, Blob.valueOf(data))));
  System.debug(EncodingUtil.convertToHex(Crypto.encrypt('AES192', k192, iv, Blob.valueOf(data))));
  System.debug(EncodingUtil.convertToHex(Crypto.encrypt('AES256', k256, iv, Blob.valueOf(data))));
  System.debug(Crypto.decrypt('AES256', k256, iv, Crypto.encrypt('AES256', k256, iv, Blob.valueOf(data))).toString());
}
System.debug(EncodingUtil.convertToHex(Crypto.encrypt('AES128-CBC', k128, iv, Blob.valueOf('secret'))));
System.debug(EncodingUtil.convertToHex(Crypto.encrypt('AES192-CBC', k192, iv, Blob.valueOf('secret'))));
System.debug(EncodingUtil.convertToHex(Crypto.encrypt('AES256-CBC', k256, iv, Blob.valueOf('secret'))));
Blob hidden = Crypto.encrypt('AES128', k128, iv, Blob.valueOf('secret'));
for (String alg : new List<String>{ 'aes128', 'Aes128', 'aes128-cbc', 'AES128-cbc', 'Aes128-Cbc' }) {
  System.debug(alg);
  try { System.debug(EncodingUtil.convertToHex(Crypto.encrypt(alg, k128, iv, Blob.valueOf('secret')))); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
  try { System.debug(Crypto.decrypt(alg, k128, iv, hidden).toString()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
