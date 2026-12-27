// What Crypto.sign and verify refuse, with keys made for this case: unknown algorithms, keys of the wrong form or family, and null.
Blob key = EncodingUtil.base64Decode('MIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQC1o/NxdRI/+V8zao71c0CojFNcBrrvunarxjNZQo0srwNRVpHMQZ+RYouFgRoS0+wN/8xdhPClF+5gJcl2z+nDn378RZJReo/dR7z91/nb0F0oC/KAoAcCqXnx2yrhTAkqxgYbjailTSn6EdAHSh7TKBhClck7RC2KmZlprHGY8kipz/yOZh6og75GmyTL25L8lUqrF2LqD69jSAHejufAJGwN5Pt7bt60fcbUdMLLdRpZFtGIICWQIioWOWNtfF3tIgkutEzBu1WjnH0Hv8QmqxMKIZxMiWoKLphSMbpxaJpIGlYUS7HHwM3BvnN0tYDXukcyTh9hLt6xnEm3I+NHAgMBAAECggEAETPEa8upPXh3KlNpKUMPrea8Q6GPiqyfbd0zd7yfH3WOXDb/+oGB2dmkr7FuWrd0n6QeIq04bSo7CngJqxWTD1JySvSmdXj6BFGK9doXxlg8D6gyAI8nRXqaG0GlFKPdf7jeqIqzR2nAvqIj5XeA5oE26vdskLmq5nltggiG1EkqRYusMk9kU/VHlZgqLQESI0PriVb+jeCJR2CohQheSSkSOMGxTd6ryFeuMi46vkjoim0+hw6N2OptfuKisdTc8Pw8jMkGNa4FKZ71tGJeNnxvj7NvGwltht/4hR9ZhgfRbhBnSYh1wqEoOh8m3aZOBRx++Fr5WxEkRSAJ1ObD4QKBgQDi2qHStjbhVLA6hXCTa2Gyuk8YK8H4QP33cgmiKM2RJEfZ/G99ES6qRJiXiyewyGhm8s0s1UnjhAkw+jX4YDgoRLJorpuxBhGchB+IPsN/NQBxKgVrNrWrtroX2n0drVZPdQvA09t+g1HwLtHGmuBMSuq0eXaBhcn8ga4+fQQoowKBgQDM+jdGlHK4Gi44PQZH6Ss2znsKoRsgb81lH76D/d8eV11ku3Nt0yBnn27JXAljjDh4TslNMJCnCg0o5o2cCGPh0yxcNbvDjDFxUJfgWqnHvbKFqFT+1AgTOafkSvH8usbquedfAIuBuiqN6pyP8heY8HeiI/JUFHxImo09yIkRDQKBgHCNkSR+i5QY9KbUdhpueLa4gW24qDCH7nnK9sSiAfw1SAD7okUnNUP9bMgjnrmzdTk+1lWcLWDYrcbDHevxsWspSmtt1olqPWqukwaCPXTr0yBSfQXIyzI7IvGa0eDbk6swo3g0pP6MISdN0376cLbppLGOYiG5Q5IotU8DsACJAoGBAMAzb1lTIS7X/bbmIdmUHd1KR71zy4fizemglngVuP0uVnh5/IZijeQcbzmIf5VEij7lQYSLoVe/6Q8NAIPqqh26ccIU8HcwIbxrIb5RxRlyGs+RRAGet+OvEGrUi4u7Z4H5x6YhUK7X7ccc0ql3DAFwmf0DT9rfSpqZsQ7Z1wyRAoGBAM1nWNkTfKRurJ8pe/Y2TeVTiyWwpi7WmV35TVR5Zms4YkS9BI94yx9vCohtaXD4kKZe8rqtphZUyWlwXxcEtcWslGtkfBFKvk9dTED/qlOrDmSfCO0f6LRtSl+4P4WaDHPsHXdGZzt6G9QDF7dEBAK9RawfVJrRTI1VfaIclECy');
Blob pubKey = EncodingUtil.base64Decode('MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAtaPzcXUSP/lfM2qO9XNAqIxTXAa677p2q8YzWUKNLK8DUVaRzEGfkWKLhYEaEtPsDf/MXYTwpRfuYCXJds/pw59+/EWSUXqP3Ue8/df529BdKAvygKAHAql58dsq4UwJKsYGG42opU0p+hHQB0oe0ygYQpXJO0QtipmZaaxxmPJIqc/8jmYeqIO+Rpsky9uS/JVKqxdi6g+vY0gB3o7nwCRsDeT7e27etH3G1HTCy3UaWRbRiCAlkCIqFjljbXxd7SIJLrRMwbtVo5x9B7/EJqsTCiGcTIlqCi6YUjG6cWiaSBpWFEuxx8DNwb5zdLWA17pHMk4fYS7esZxJtyPjRwIDAQAB');
Blob pkcs1 = EncodingUtil.base64Decode('MIIEpAIBAAKCAQEAtaPzcXUSP/lfM2qO9XNAqIxTXAa677p2q8YzWUKNLK8DUVaRzEGfkWKLhYEaEtPsDf/MXYTwpRfuYCXJds/pw59+/EWSUXqP3Ue8/df529BdKAvygKAHAql58dsq4UwJKsYGG42opU0p+hHQB0oe0ygYQpXJO0QtipmZaaxxmPJIqc/8jmYeqIO+Rpsky9uS/JVKqxdi6g+vY0gB3o7nwCRsDeT7e27etH3G1HTCy3UaWRbRiCAlkCIqFjljbXxd7SIJLrRMwbtVo5x9B7/EJqsTCiGcTIlqCi6YUjG6cWiaSBpWFEuxx8DNwb5zdLWA17pHMk4fYS7esZxJtyPjRwIDAQABAoIBABEzxGvLqT14dypTaSlDD63mvEOhj4qsn23dM3e8nx91jlw2//qBgdnZpK+xblq3dJ+kHiKtOG0qOwp4CasVkw9Sckr0pnV4+gRRivXaF8ZYPA+oMgCPJ0V6mhtBpRSj3X+43qiKs0dpwL6iI+V3gOaBNur3bJC5quZ5bYIIhtRJKkWLrDJPZFP1R5WYKi0BEiND64lW/o3giUdgqIUIXkkpEjjBsU3eq8hXrjIuOr5I6IptPocOjdjqbX7iorHU3PD8PIzJBjWuBSme9bRiXjZ8b4+zbxsJbYbf+IUfWYYH0W4QZ0mIdcKhKDofJt2mTgUcfvha+VsRJEUgCdTmw+ECgYEA4tqh0rY24VSwOoVwk2thsrpPGCvB+ED993IJoijNkSRH2fxvfREuqkSYl4snsMhoZvLNLNVJ44QJMPo1+GA4KESyaK6bsQYRnIQfiD7DfzUAcSoFaza1q7a6F9p9Ha1WT3ULwNPbfoNR8C7RxprgTErqtHl2gYXJ/IGuPn0EKKMCgYEAzPo3RpRyuBouOD0GR+krNs57CqEbIG/NZR++g/3fHlddZLtzbdMgZ59uyVwJY4w4eE7JTTCQpwoNKOaNnAhj4dMsXDW7w4wxcVCX4Fqpx72yhahU/tQIEzmn5Erx/LrG6rnnXwCLgboqjeqcj/IXmPB3oiPyVBR8SJqNPciJEQ0CgYBwjZEkfouUGPSm1HYabni2uIFtuKgwh+55yvbEogH8NUgA+6JFJzVD/WzII565s3U5PtZVnC1g2K3Gwx3r8bFrKUprbdaJaj1qrpMGgj1069MgUn0FyMsyOyLxmtHg25OrMKN4NKT+jCEnTdN++nC26aSxjmIhuUOSKLVPA7AAiQKBgQDAM29ZUyEu1/225iHZlB3dSke9c8uH4s3poJZ4Fbj9LlZ4efyGYo3kHG85iH+VRIo+5UGEi6FXv+kPDQCD6qodunHCFPB3MCG8ayG+UcUZchrPkUQBnrfjrxBq1IuLu2eB+cemIVCu1+3HHNKpdwwBcJn9A0/a30qambEO2dcMkQKBgQDNZ1jZE3ykbqyfKXv2Nk3lU4slsKYu1pld+U1UeWZrOGJEvQSPeMsfbwqIbWlw+JCmXvK6raYWVMlpcF8XBLXFrJRrZHwRSr5PXUxA/6pTqw5knwjtH+i0bUpfuD+Fmgxz7B13Rmc7ehvUAxe3RAQCvUWsH1Sa0UyNVX2iHJRAsg==');
Blob pkcs1Pub = EncodingUtil.base64Decode('MIIBCgKCAQEAtaPzcXUSP/lfM2qO9XNAqIxTXAa677p2q8YzWUKNLK8DUVaRzEGfkWKLhYEaEtPsDf/MXYTwpRfuYCXJds/pw59+/EWSUXqP3Ue8/df529BdKAvygKAHAql58dsq4UwJKsYGG42opU0p+hHQB0oe0ygYQpXJO0QtipmZaaxxmPJIqc/8jmYeqIO+Rpsky9uS/JVKqxdi6g+vY0gB3o7nwCRsDeT7e27etH3G1HTCy3UaWRbRiCAlkCIqFjljbXxd7SIJLrRMwbtVo5x9B7/EJqsTCiGcTIlqCi6YUjG6cWiaSBpWFEuxx8DNwb5zdLWA17pHMk4fYS7esZxJtyPjRwIDAQAB');
Blob ecKey = EncodingUtil.base64Decode('MIGHAgEAMBMGByqGSM49AgEGCCqGSM49AwEHBG0wawIBAQQgPmQthSeTdQrIHGoSw+tc9lxXIEbG5aPzmVBUbOCtu8qhRANCAAR9Tut2YWYmxBNmRFfbxdEcwFkwh3gKa3dyH4exkkchaP7s9TgadHds1qNXPD51eBlkw4jTnACWfauhWw0l8WP6');
Blob ecPub = EncodingUtil.base64Decode('MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEfU7rdmFmJsQTZkRX28XRHMBZMId4Cmt3ch+HsZJHIWj+7PU4GnR3bNajVzw+dXgZZMOI05wAln2roVsNJfFj+g==');
Blob edKey = EncodingUtil.base64Decode('MC4CAQAwBQYDK2VwBCIEIKk0arCnp35ZtU3TDk5tSGsOiwwi93TCMY3JIC6kcyV9');
Blob edPub = EncodingUtil.base64Decode('MCowBQYDK2VwAyEAeU5Vcwl1BIb+vhzhmFx5/Mlxa7XxRKXm6mzMexD3AeU=');
Blob data = Blob.valueOf('Napex signs this');
Blob junk = Blob.valueOf('not a key');
Blob empty = Blob.valueOf('');
Blob big = Blob.valueOf('k'.repeat(5000));
Blob sig = Crypto.sign('RSA-SHA256', data, key);
for (String alg : new List<String>{ '', 'SHA256', 'RSASHA256', 'RSA_SHA256', 'SHA256withRSA', 'RSA-SHA224', 'RSA-SHA3-256', 'RSA-MD5', 'RSA-PSS', 'ECDSA', 'ECDSA-SHA1', 'ECDSA-SHA384-PLAIN', 'HmacSHA256', 'ES1' }) {
  System.debug(alg);
  try { System.debug(Crypto.sign(alg, data, key).size()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
System.debug('unknown algorithm and junk key');
try { System.debug(Crypto.sign('nope', data, junk)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('private keys');
for (Blob bad : new List<Blob>{ junk, empty, big, pubKey, pkcs1, ecKey, edKey }) {
  try { System.debug(Crypto.sign('RSA-SHA256', data, bad).size()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
for (Blob bad : new List<Blob>{ junk, empty, ecPub, key }) {
  try { System.debug(Crypto.sign('ECDSA-SHA256', data, bad).size()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
  try { System.debug(Crypto.sign('ES256', data, bad).size()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
try { System.debug(Crypto.sign('ES256', data, key).size()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
Blob sec1 = EncodingUtil.base64Decode('MHcCAQEEID5kLYUnk3UKyBxqEsPrXPZcVyBGxuWj85lQVGzgrbvKoAoGCCqGSM49AwEHoUQDQgAEfU7rdmFmJsQTZkRX28XRHMBZMId4Cmt3ch+HsZJHIWj+7PU4GnR3bNajVzw+dXgZZMOI05wAln2roVsNJfFj+g==');
System.debug('SEC1 private key');
try { System.debug(Crypto.sign('ECDSA-SHA256', data, sec1).size() > 60); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.sign('ES256', data, sec1).size()); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
System.debug('public keys');
for (Blob bad : new List<Blob>{ junk, empty, big, key, pkcs1Pub, ecPub, edPub }) {
  try { System.debug(Crypto.verify('RSA-SHA256', data, sig, bad)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
for (Blob bad : new List<Blob>{ junk, empty, pubKey, ecKey }) {
  try { System.debug(Crypto.verify('ECDSA-SHA256', data, sig, bad)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
  try { System.debug(Crypto.verify('ES256', data, sig, bad)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
}
System.debug('null');
String noAlg = null;
Blob none = null;
try { System.debug(Crypto.sign(noAlg, data, key)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.sign('RSA', none, key)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.sign('RSA', data, none)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.sign('nope', none, key)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify(noAlg, data, sig, pubKey)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('RSA', none, sig, pubKey)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('RSA', data, none, pubKey)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('RSA', data, sig, none)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
try { System.debug(Crypto.verify('nope', data, sig, none)); } catch (Exception e) { System.debug(e.getTypeName() + ': ' + e.getMessage()); }
