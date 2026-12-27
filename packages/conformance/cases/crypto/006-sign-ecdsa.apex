// Crypto.sign and verify with elliptic curve keys made for this case: the shape of each algorithm's signature, and signatures made outside the org.
Blob p256 = EncodingUtil.base64Decode('MIGHAgEAMBMGByqGSM49AgEGCCqGSM49AwEHBG0wawIBAQQgPmQthSeTdQrIHGoSw+tc9lxXIEbG5aPzmVBUbOCtu8qhRANCAAR9Tut2YWYmxBNmRFfbxdEcwFkwh3gKa3dyH4exkkchaP7s9TgadHds1qNXPD51eBlkw4jTnACWfauhWw0l8WP6');
Blob p256Pub = EncodingUtil.base64Decode('MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEfU7rdmFmJsQTZkRX28XRHMBZMId4Cmt3ch+HsZJHIWj+7PU4GnR3bNajVzw+dXgZZMOI05wAln2roVsNJfFj+g==');
Blob p384 = EncodingUtil.base64Decode('MIG2AgEAMBAGByqGSM49AgEGBSuBBAAiBIGeMIGbAgEBBDAAa43dCOj5HKVzUNf3HHDo4r9PsOMExECr7ouVyhecxVfZtKqwcj2Hm5F/OLwT8rqhZANiAART/OUozOofvfIq+iV0FUUAi3/YuvLYAyvVqA9Xl0UgGpCZuMNpcdXrya1dJYTIW5tGxHK7JyocHRm2vyN+NncYBUTQ+wOvZcUtqJh8aZ65+vv81XQDmkWJ+NQ9CZLY5qI=');
Blob p384Pub = EncodingUtil.base64Decode('MHYwEAYHKoZIzj0CAQYFK4EEACIDYgAEU/zlKMzqH73yKvoldBVFAIt/2Lry2AMr1agPV5dFIBqQmbjDaXHV68mtXSWEyFubRsRyuycqHB0Ztr8jfjZ3GAVE0PsDr2XFLaiYfGmeufr7/NV0A5pFifjUPQmS2Oai');
Blob p521 = EncodingUtil.base64Decode('MIHuAgEAMBAGByqGSM49AgEGBSuBBAAjBIHWMIHTAgEBBEIAI5pKDXed2/cRnKa+qVyTyTzVwqZgoqcFKAAjXVXCRbXcpEsah3QcQ3glWWbcdedpr9KPH2UKuGpf3f7+Qm7K1GGhgYkDgYYABAEpKO7tHXD5H3g9Ua+b7sbUdr0BQFajX4JnNKy0VGGuVeyD+TTGygwAY9cVp1xlHAcUGzbZlOkTSZo+B8GUZ6L9+wB3Rio2Ql4M0Xt2CMJtuMDniCyY9rHuqRgQXSxELePJXJd8XSxjMTiaqqvc2tUXSe38c3fi5YndW3xopEXAE2mHrg==');
Blob p521Pub = EncodingUtil.base64Decode('MIGbMBAGByqGSM49AgEGBSuBBAAjA4GGAAQBKSju7R1w+R94PVGvm+7G1Ha9AUBWo1+CZzSstFRhrlXsg/k0xsoMAGPXFadcZRwHFBs22ZTpE0maPgfBlGei/fsAd0YqNkJeDNF7dgjCbbjA54gsmPax7qkYEF0sRC3jyVyXfF0sYzE4mqqr3NrVF0nt/HN34uWJ3Vt8aKRFwBNph64=');
Blob data = Blob.valueOf('Napex signs this');
Blob other = Blob.valueOf('Napex signs that');
System.debug('ECDSA-SHA256');
try {
  Blob sig = Crypto.sign('ECDSA-SHA256', data, p256);
  System.debug(EncodingUtil.convertToHex(sig).startsWith('30') && sig.size() > 60);
  System.debug(sig == Crypto.sign('ECDSA-SHA256', data, p256));
  System.debug(Crypto.verify('ECDSA-SHA256', data, sig, p256Pub));
  System.debug(Crypto.verify('ECDSA-SHA256', other, sig, p256Pub));
} catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256-PLAIN');
try {
  Blob sig = Crypto.sign('ECDSA-SHA256-PLAIN', data, p256);
  System.debug(sig.size());
  System.debug(sig == Crypto.sign('ECDSA-SHA256-PLAIN', data, p256));
  System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, sig, p256Pub));
  System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', other, sig, p256Pub));
} catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA384');
try {
  Blob sig = Crypto.sign('ECDSA-SHA384', data, p384);
  System.debug(EncodingUtil.convertToHex(sig).startsWith('30') && sig.size() > 60);
  System.debug(sig == Crypto.sign('ECDSA-SHA384', data, p384));
  System.debug(Crypto.verify('ECDSA-SHA384', data, sig, p384Pub));
  System.debug(Crypto.verify('ECDSA-SHA384', other, sig, p384Pub));
} catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA512');
try {
  Blob sig = Crypto.sign('ECDSA-SHA512', data, p521);
  System.debug(EncodingUtil.convertToHex(sig).startsWith('30') && sig.size() > 60);
  System.debug(sig == Crypto.sign('ECDSA-SHA512', data, p521));
  System.debug(Crypto.verify('ECDSA-SHA512', data, sig, p521Pub));
  System.debug(Crypto.verify('ECDSA-SHA512', other, sig, p521Pub));
} catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ES256');
try {
  Blob sig = Crypto.sign('ES256', data, p256);
  System.debug(sig.size());
  System.debug(sig == Crypto.sign('ES256', data, p256));
  System.debug(Crypto.verify('ES256', data, sig, p256Pub));
  System.debug(Crypto.verify('ES256', other, sig, p256Pub));
} catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ES384');
try {
  Blob sig = Crypto.sign('ES384', data, p384);
  System.debug(sig.size());
  System.debug(sig == Crypto.sign('ES384', data, p384));
  System.debug(Crypto.verify('ES384', data, sig, p384Pub));
  System.debug(Crypto.verify('ES384', other, sig, p384Pub));
} catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ES512');
try {
  Blob sig = Crypto.sign('ES512', data, p521);
  System.debug(sig.size());
  System.debug(sig == Crypto.sign('ES512', data, p521));
  System.debug(Crypto.verify('ES512', data, sig, p521Pub));
  System.debug(Crypto.verify('ES512', other, sig, p521Pub));
} catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
Blob derSig = EncodingUtil.base64Decode('MEUCIQCOvsVuE6k2jw/h9e7dbXoxclTFOs9bZ2YozS60/FY8UQIgY52aSk3zJ6bHjhiTR0hYiyXbEfHVsfEsv9DCxV0nO4w=');
Blob rawSig = EncodingUtil.base64Decode('yZaeeKqviChSnKP2vs7cFYq2sJcCZ9Fa2TL1KnPxaewXm8XWQB2aCKIXHYB+BYGjjsb/Cium/V27kt9pTIFbeA==');
System.debug('ECDSA-SHA256 derSig');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, derSig, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256 rawSig');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, rawSig, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256-PLAIN derSig');
try { System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, derSig, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256-PLAIN rawSig');
try { System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, rawSig, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ES256 derSig');
try { System.debug(Crypto.verify('ES256', data, derSig, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ES256 rawSig');
try { System.debug(Crypto.verify('ES256', data, rawSig, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ecdsa-sha256 derSig');
try { System.debug(Crypto.verify('ecdsa-sha256', data, derSig, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ecdsa-sha256 rawSig');
try { System.debug(Crypto.verify('ecdsa-sha256', data, rawSig, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('es256 derSig');
try { System.debug(Crypto.verify('es256', data, derSig, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('es256 rawSig');
try { System.debug(Crypto.verify('es256', data, rawSig, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256 and ES256 with p384');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, Crypto.sign('ECDSA-SHA256', data, p384), p384Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.sign('ES256', data, p384).size()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256 and ES256 with p521');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, Crypto.sign('ECDSA-SHA256', data, p521), p521Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.sign('ES256', data, p521).size()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ES512 with p256');
try { System.debug(Crypto.sign('ES512', data, p256).size()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
Blob k1 = EncodingUtil.base64Decode('MIGEAgEAMBAGByqGSM49AgEGBSuBBAAKBG0wawIBAQQgCe8SuFHaM18qauj3LtBNQ9+nWSp2ajTzdzKTN3L7LHyhRANCAAS5ytSlnekvCp0Y65BbhDfdlHHVYTxT8W9xc0OO6IV8Q7SxN0CHx8se14rVJ5h5zRjaNp81gX5PTByY2+O0gYI1');
Blob k1Pub = EncodingUtil.base64Decode('MFYwEAYHKoZIzj0CAQYFK4EEAAoDQgAEucrUpZ3pLwqdGOuQW4Q33ZRx1WE8U/FvcXNDjuiFfEO0sTdAh8fLHteK1SeYec0Y2jafNYF+T0wcmNvjtIGCNQ==');
System.debug('secp256k1');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, Crypto.sign('ECDSA-SHA256', data, k1), k1Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('empty and junk signatures');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, Blob.valueOf(''), p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('ECDSA-SHA256', data, Blob.valueOf('not a signature'), p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, Blob.valueOf(''), p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, Blob.valueOf('not a signature'), p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('ES256', data, Blob.valueOf(''), p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('ES256', data, Blob.valueOf('not a signature'), p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
Blob derLonger = EncodingUtil.base64Decode('MEYCIQCf4Qglm7jesT05/C3k24hk7Et6vmUQ5CGI9DuOmwrN1wIhAKiygCOZCWaZP6IMWFf2hmVwnlub4imL/y3ZzEmw+/4yAA==');
System.debug('ECDSA-SHA256 derLonger');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, derLonger, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256-PLAIN derLonger');
try { System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, derLonger, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ES256 derLonger');
try { System.debug(Crypto.verify('ES256', data, derLonger, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
Blob derShorter = EncodingUtil.base64Decode('MEYCIQCf4Qglm7jesT05/C3k24hk7Et6vmUQ5CGI9DuOmwrN1wIhAKiygCOZCWaZP6IMWFf2hmVwnlub4imL/y3ZzEmw+/4=');
System.debug('ECDSA-SHA256 derShorter');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, derShorter, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256-PLAIN derShorter');
try { System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, derShorter, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ES256 derShorter');
try { System.debug(Crypto.verify('ES256', data, derShorter, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
Blob derOneInteger = EncodingUtil.base64Decode('MAMCAQE=');
System.debug('ECDSA-SHA256 derOneInteger');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, derOneInteger, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256-PLAIN derOneInteger');
try { System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, derOneInteger, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ES256 derOneInteger');
try { System.debug(Crypto.verify('ES256', data, derOneInteger, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
Blob derZeros = EncodingUtil.base64Decode('MAYCAQACAQA=');
System.debug('ECDSA-SHA256 derZeros');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, derZeros, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256-PLAIN derZeros');
try { System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, derZeros, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ES256 derZeros');
try { System.debug(Crypto.verify('ES256', data, derZeros, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
Blob rawLonger = EncodingUtil.base64Decode('6B3YK1vtA4wIJ2kw1hhcLlgyegndktD3bDPpDELhLfe86y1GTJmCfiYxYWv3AMs0ywe/2dXkboZWaxvpTOPBnwA=');
System.debug('ECDSA-SHA256 rawLonger');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, rawLonger, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256-PLAIN rawLonger');
try { System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, rawLonger, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ES256 rawLonger');
try { System.debug(Crypto.verify('ES256', data, rawLonger, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
Blob rawShorter = EncodingUtil.base64Decode('6B3YK1vtA4wIJ2kw1hhcLlgyegndktD3bDPpDELhLfe86y1GTJmCfiYxYWv3AMs0ywe/2dXkboZWaxvpTOPB');
System.debug('ECDSA-SHA256 rawShorter');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, rawShorter, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256-PLAIN rawShorter');
try { System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, rawShorter, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ES256 rawShorter');
try { System.debug(Crypto.verify('ES256', data, rawShorter, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
Blob rawZeros = EncodingUtil.base64Decode('AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA==');
System.debug('ECDSA-SHA256 rawZeros');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, rawZeros, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256-PLAIN rawZeros');
try { System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, rawZeros, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ES256 rawZeros');
try { System.debug(Crypto.verify('ES256', data, rawZeros, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
