// Crypto.sign and verify with RSA keys made for this case: every algorithm name, what each signs, and verify true and false.
Blob key = EncodingUtil.base64Decode('MIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQC1o/NxdRI/+V8zao71c0CojFNcBrrvunarxjNZQo0srwNRVpHMQZ+RYouFgRoS0+wN/8xdhPClF+5gJcl2z+nDn378RZJReo/dR7z91/nb0F0oC/KAoAcCqXnx2yrhTAkqxgYbjailTSn6EdAHSh7TKBhClck7RC2KmZlprHGY8kipz/yOZh6og75GmyTL25L8lUqrF2LqD69jSAHejufAJGwN5Pt7bt60fcbUdMLLdRpZFtGIICWQIioWOWNtfF3tIgkutEzBu1WjnH0Hv8QmqxMKIZxMiWoKLphSMbpxaJpIGlYUS7HHwM3BvnN0tYDXukcyTh9hLt6xnEm3I+NHAgMBAAECggEAETPEa8upPXh3KlNpKUMPrea8Q6GPiqyfbd0zd7yfH3WOXDb/+oGB2dmkr7FuWrd0n6QeIq04bSo7CngJqxWTD1JySvSmdXj6BFGK9doXxlg8D6gyAI8nRXqaG0GlFKPdf7jeqIqzR2nAvqIj5XeA5oE26vdskLmq5nltggiG1EkqRYusMk9kU/VHlZgqLQESI0PriVb+jeCJR2CohQheSSkSOMGxTd6ryFeuMi46vkjoim0+hw6N2OptfuKisdTc8Pw8jMkGNa4FKZ71tGJeNnxvj7NvGwltht/4hR9ZhgfRbhBnSYh1wqEoOh8m3aZOBRx++Fr5WxEkRSAJ1ObD4QKBgQDi2qHStjbhVLA6hXCTa2Gyuk8YK8H4QP33cgmiKM2RJEfZ/G99ES6qRJiXiyewyGhm8s0s1UnjhAkw+jX4YDgoRLJorpuxBhGchB+IPsN/NQBxKgVrNrWrtroX2n0drVZPdQvA09t+g1HwLtHGmuBMSuq0eXaBhcn8ga4+fQQoowKBgQDM+jdGlHK4Gi44PQZH6Ss2znsKoRsgb81lH76D/d8eV11ku3Nt0yBnn27JXAljjDh4TslNMJCnCg0o5o2cCGPh0yxcNbvDjDFxUJfgWqnHvbKFqFT+1AgTOafkSvH8usbquedfAIuBuiqN6pyP8heY8HeiI/JUFHxImo09yIkRDQKBgHCNkSR+i5QY9KbUdhpueLa4gW24qDCH7nnK9sSiAfw1SAD7okUnNUP9bMgjnrmzdTk+1lWcLWDYrcbDHevxsWspSmtt1olqPWqukwaCPXTr0yBSfQXIyzI7IvGa0eDbk6swo3g0pP6MISdN0376cLbppLGOYiG5Q5IotU8DsACJAoGBAMAzb1lTIS7X/bbmIdmUHd1KR71zy4fizemglngVuP0uVnh5/IZijeQcbzmIf5VEij7lQYSLoVe/6Q8NAIPqqh26ccIU8HcwIbxrIb5RxRlyGs+RRAGet+OvEGrUi4u7Z4H5x6YhUK7X7ccc0ql3DAFwmf0DT9rfSpqZsQ7Z1wyRAoGBAM1nWNkTfKRurJ8pe/Y2TeVTiyWwpi7WmV35TVR5Zms4YkS9BI94yx9vCohtaXD4kKZe8rqtphZUyWlwXxcEtcWslGtkfBFKvk9dTED/qlOrDmSfCO0f6LRtSl+4P4WaDHPsHXdGZzt6G9QDF7dEBAK9RawfVJrRTI1VfaIclECy');
Blob pubKey = EncodingUtil.base64Decode('MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAtaPzcXUSP/lfM2qO9XNAqIxTXAa677p2q8YzWUKNLK8DUVaRzEGfkWKLhYEaEtPsDf/MXYTwpRfuYCXJds/pw59+/EWSUXqP3Ue8/df529BdKAvygKAHAql58dsq4UwJKsYGG42opU0p+hHQB0oe0ygYQpXJO0QtipmZaaxxmPJIqc/8jmYeqIO+Rpsky9uS/JVKqxdi6g+vY0gB3o7nwCRsDeT7e27etH3G1HTCy3UaWRbRiCAlkCIqFjljbXxd7SIJLrRMwbtVo5x9B7/EJqsTCiGcTIlqCi6YUjG6cWiaSBpWFEuxx8DNwb5zdLWA17pHMk4fYS7esZxJtyPjRwIDAQAB');
Blob otherPub = EncodingUtil.base64Decode('MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAuD5O02hN1eGgZSXMNGwdrymCjAhyoI3TTFQXuNH4iN+oX6DlvnXsAtFBQ1XrXs7wnsXJvWcVB42qV16xZudWUp+Szv/t9alwQNqbozaLkLVbiUByXAjaOJBnvrKghglOdDPPS1fIm8bwEz3d5czkmurygkDeq18ea55d1C3G1CqF85vPVL2v9wLC+PV4F+KGYz7QRASoPl32yOZJI9sFt2zK/NMf35eKj2BcvLv7V3h6r5a3YG8mP3ey+Qu75Cemk/hxly0ltb2k1sFS5PBgjpMnZXHZkJ9CcHZprAVO6/mIILCWx3/ycuZxtWp/k1rg9p8m9vt40Qm0SHvW/YoFGwIDAQAB');
Blob data = Blob.valueOf('Napex signs this');
Blob empty = Blob.valueOf('');
for (String alg : new List<String>{ 'RSA', 'RSA-SHA1', 'RSA-SHA256', 'RSA-SHA384', 'RSA-SHA512', 'rsa-sha256', 'Rsa-Sha512', 'rsa' }) {
  System.debug(alg);
  try {
    Blob sig = Crypto.sign(alg, data, key);
    System.debug(EncodingUtil.base64Encode(sig));
    System.debug(Crypto.verify(alg, data, sig, pubKey));
    System.debug(Crypto.verify(alg, Blob.valueOf('Napex signs that'), sig, pubKey));
    System.debug(Crypto.verify(alg, data, sig, otherPub));
  } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
try { System.debug(EncodingUtil.base64Encode(Crypto.sign('RSA-SHA256', empty, key))); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
Blob sig = Crypto.sign('RSA-SHA256', data, key);
try { System.debug(Crypto.verify('RSA-SHA512', data, sig, pubKey)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('RSA-SHA256', empty, Crypto.sign('RSA-SHA256', empty, key), pubKey)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
String hex = EncodingUtil.convertToHex(sig);
Blob tampered = EncodingUtil.convertFromHex(hex.left(510) + (hex.right(2) == '00' ? '01' : '00'));
try { System.debug(Crypto.verify('RSA-SHA256', data, tampered, pubKey)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('RSA-SHA256', data, EncodingUtil.convertFromHex(hex.left(510)), pubKey)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('RSA-SHA256', data, EncodingUtil.convertFromHex(hex + '00'), pubKey)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('RSA-SHA256', data, EncodingUtil.convertFromHex(hex.left(2)), pubKey)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('RSA-SHA256', data, empty, pubKey)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('RSA-SHA256', data, Blob.valueOf('not a signature'), pubKey)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
Blob smallKey = EncodingUtil.base64Decode('MIIBUwIBADANBgkqhkiG9w0BAQEFAASCAT0wggE5AgEAAkEAlX9nqU+pG/swk0EIJkK4MI+o68J9b+GmdTR8kuGds8fl2E7i4hfUSdWPyaJg6Y8LqWs40uvPVom6dW8GHAdMEwIDAQABAkAm18eTUkNaJdXlLMx1RHifBXSabRoya6rYYR7M+xoCj9QbcaYR+u2qhBPlw6GkCvp4ymk4vTGrDHXOc+w4QNABAiEAw6XJtn3QIBlTy3tbrU6Q5HBBUnLbCNJ/hAxoU3sOrhMCIQDDnSzuRsxep24gSVoicQIlAHEhj+XNTrooiP4eRSCqAQIgNVFE+1qmEVlVoKppfX1ftyFwa8upLWpQHehTtgxfH8kCIGi/g83cj5eoJKqZXPDQfwt9XxdPzQjRvZHzOdDPx5wBAiApJJ/WcbRQWkxJ2XLUiReIMv3YW8hwt0ABdAw91Rjqag==');
Blob smallPub = EncodingUtil.base64Decode('MFwwDQYJKoZIhvcNAQEBBQADSwAwSAJBAJV/Z6lPqRv7MJNBCCZCuDCPqOvCfW/hpnU0fJLhnbPH5dhO4uIX1EnVj8miYOmPC6lrONLrz1aJunVvBhwHTBMCAwEAAQ==');
try { System.debug(EncodingUtil.base64Encode(Crypto.sign('RSA-SHA256', data, smallKey))); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('RSA-SHA256', data, Crypto.sign('RSA-SHA256', data, smallKey), smallPub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(EncodingUtil.base64Encode(Crypto.sign('RSA-SHA384', data, smallKey))); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(EncodingUtil.base64Encode(Crypto.sign('RSA-SHA512', data, smallKey))); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('RSA-SHA512', data, sig, smallPub)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
