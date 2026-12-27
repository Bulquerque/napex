// Crypto.sign and verify with elliptic curves at the edges: PLAIN on other curves, numbers out of range, odd DER and keys ECDSA does not take.
Blob p256 = EncodingUtil.base64Decode('MIGHAgEAMBMGByqGSM49AgEGCCqGSM49AwEHBG0wawIBAQQgPmQthSeTdQrIHGoSw+tc9lxXIEbG5aPzmVBUbOCtu8qhRANCAAR9Tut2YWYmxBNmRFfbxdEcwFkwh3gKa3dyH4exkkchaP7s9TgadHds1qNXPD51eBlkw4jTnACWfauhWw0l8WP6');
Blob p256Pub = EncodingUtil.base64Decode('MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEfU7rdmFmJsQTZkRX28XRHMBZMId4Cmt3ch+HsZJHIWj+7PU4GnR3bNajVzw+dXgZZMOI05wAln2roVsNJfFj+g==');
Blob p384 = EncodingUtil.base64Decode('MIG2AgEAMBAGByqGSM49AgEGBSuBBAAiBIGeMIGbAgEBBDAAa43dCOj5HKVzUNf3HHDo4r9PsOMExECr7ouVyhecxVfZtKqwcj2Hm5F/OLwT8rqhZANiAART/OUozOofvfIq+iV0FUUAi3/YuvLYAyvVqA9Xl0UgGpCZuMNpcdXrya1dJYTIW5tGxHK7JyocHRm2vyN+NncYBUTQ+wOvZcUtqJh8aZ65+vv81XQDmkWJ+NQ9CZLY5qI=');
Blob p384Pub = EncodingUtil.base64Decode('MHYwEAYHKoZIzj0CAQYFK4EEACIDYgAEU/zlKMzqH73yKvoldBVFAIt/2Lry2AMr1agPV5dFIBqQmbjDaXHV68mtXSWEyFubRsRyuycqHB0Ztr8jfjZ3GAVE0PsDr2XFLaiYfGmeufr7/NV0A5pFifjUPQmS2Oai');
Blob p521 = EncodingUtil.base64Decode('MIHuAgEAMBAGByqGSM49AgEGBSuBBAAjBIHWMIHTAgEBBEIAI5pKDXed2/cRnKa+qVyTyTzVwqZgoqcFKAAjXVXCRbXcpEsah3QcQ3glWWbcdedpr9KPH2UKuGpf3f7+Qm7K1GGhgYkDgYYABAEpKO7tHXD5H3g9Ua+b7sbUdr0BQFajX4JnNKy0VGGuVeyD+TTGygwAY9cVp1xlHAcUGzbZlOkTSZo+B8GUZ6L9+wB3Rio2Ql4M0Xt2CMJtuMDniCyY9rHuqRgQXSxELePJXJd8XSxjMTiaqqvc2tUXSe38c3fi5YndW3xopEXAE2mHrg==');
Blob p521Pub = EncodingUtil.base64Decode('MIGbMBAGByqGSM49AgEGBSuBBAAjA4GGAAQBKSju7R1w+R94PVGvm+7G1Ha9AUBWo1+CZzSstFRhrlXsg/k0xsoMAGPXFadcZRwHFBs22ZTpE0maPgfBlGei/fsAd0YqNkJeDNF7dgjCbbjA54gsmPax7qkYEF0sRC3jyVyXfF0sYzE4mqqr3NrVF0nt/HN34uWJ3Vt8aKRFwBNph64=');
Blob k1Pub = EncodingUtil.base64Decode('MFYwEAYHKoZIzj0CAQYFK4EEAAoDQgAEucrUpZ3pLwqdGOuQW4Q33ZRx1WE8U/FvcXNDjuiFfEO0sTdAh8fLHteK1SeYec0Y2jafNYF+T0wcmNvjtIGCNQ==');
Blob edKey = EncodingUtil.base64Decode('MC4CAQAwBQYDK2VwBCIEIKk0arCnp35ZtU3TDk5tSGsOiwwi93TCMY3JIC6kcyV9');
Blob edPub = EncodingUtil.base64Decode('MCowBQYDK2VwAyEAeU5Vcwl1BIb+vhzhmFx5/Mlxa7XxRKXm6mzMexD3AeU=');
Blob data = Blob.valueOf('Napex signs this');
System.debug('PLAIN p384');
try { Blob sig = Crypto.sign('ECDSA-SHA256-PLAIN', data, p384); System.debug(sig.size()); System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, sig, p384Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('PLAIN p521');
try { Blob sig = Crypto.sign('ECDSA-SHA256-PLAIN', data, p521); System.debug(sig.size()); System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, sig, p521Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
Blob high = EncodingUtil.base64Decode('/////////////////////////////////////////////////////////////////////////////////////w==');
Blob derNegative = EncodingUtil.base64Decode('MAYCAf8CAQE=');
Blob derPadded = EncodingUtil.base64Decode('MAgCAgABAgIAAQ==');
Blob derHigh = EncodingUtil.base64Decode('MEYCIQD//////////////////////////////////////////wIhAP//////////////////////////////////////////');
System.debug('ECDSA-SHA256 high');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, high, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256-PLAIN high');
try { System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, high, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ES256 high');
try { System.debug(Crypto.verify('ES256', data, high, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256 derNegative');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, derNegative, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256-PLAIN derNegative');
try { System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, derNegative, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ES256 derNegative');
try { System.debug(Crypto.verify('ES256', data, derNegative, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256 derPadded');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, derPadded, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256-PLAIN derPadded');
try { System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, derPadded, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ES256 derPadded');
try { System.debug(Crypto.verify('ES256', data, derPadded, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256 derHigh');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, derHigh, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ECDSA-SHA256-PLAIN derHigh');
try { System.debug(Crypto.verify('ECDSA-SHA256-PLAIN', data, derHigh, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('ES256 derHigh');
try { System.debug(Crypto.verify('ES256', data, derHigh, p256Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('other keys');
try { System.debug(Crypto.verify('ECDSA-SHA256', data, Crypto.sign('ECDSA-SHA256', data, p256), k1Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('ES256', data, high, k1Pub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.sign('ECDSA-SHA256', data, edKey).size()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('ECDSA-SHA256', data, high, edPub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
