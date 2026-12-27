// Crypto.decrypt with AES256-GCM on cipher text a scratch org made with the key below, made for this case: the bytes back, and each damaged part.
Blob k256 = EncodingUtil.convertFromHex('000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f');
void dec(String hex) {
  try { System.debug('ok ' + EncodingUtil.convertToHex(Crypto.decrypt('AES256-GCM', k256, null, EncodingUtil.convertFromHex(hex)))); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
dec('0ccccb01e9f3f5e6c5eb4f45ceb9f4825d6877f1319d7b039c4f719ac3');
dec('0cec44fc52b086222ad53b6e69ab431ec10859e8c275ad38a1a5150187b5a227b658ef');
dec('0ca2d63210b2b75a292968bc8ded636a68631621cb19825889122dd5566b689e72d60e7b996ab0f892d33bf2491d254a16c6be25fabeb843ba9a159af0ac748022c0e88704f33e');
String hex = '0ca2d63210b2b75a292968bc8ded636a68631621cb19825889122dd5566b689e72d60e7b996ab0f892d33bf2491d254a16c6be25fabeb843ba9a159af0ac748022c0e88704f33e';
System.debug('damaged IV, cipher text and tag');
for (Integer at : new List<Integer>{ 2, 26, hex.length() - 2 }) {
  dec(hex.left(at) + (hex.substring(at, at + 2) == '00' ? '01' : '00') + hex.substring(at + 2));
}
dec(hex.left(hex.length() - 2));
