// JSON.serialize of an HttpResponse: empty and filled, bare, in a map and a class, without nulls and pretty.
class Holder {
  public HttpResponse response;
  public String after;
}
void show(String label, Object v) {
  try {
    System.debug(label + ' -> ' + JSON.serialize(v));
  } catch (Exception e) {
    System.debug(label + ' -> ' + e.getTypeName() + ': ' + e.getMessage());
  }
  try {
    System.debug(label + ' no nulls -> ' + JSON.serialize(v, true));
  } catch (Exception e) {
    System.debug(label + ' no nulls -> ' + e.getTypeName() + ': ' + e.getMessage());
  }
  try {
    System.debug(label + ' pretty -> ' + JSON.serializePretty(v).replace('\n', '\\n'));
  } catch (Exception e) {
    System.debug(label + ' pretty -> ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
HttpResponse empty = new HttpResponse();
HttpResponse filled = new HttpResponse();
filled.setStatus('Not Found');
filled.setStatusCode(404);
filled.setBody('{"a":"b"}\n');
filled.setHeader('Content-Type', 'application/json');
filled.setHeader('X-Zeta', 'z');
filled.setHeader('a', '');
HttpResponse blobbed = new HttpResponse();
blobbed.setBodyAsBlob(Blob.valueOf('hej æ'));
List<HttpResponse> responses = new List<HttpResponse>{ empty, filled, blobbed };
for (Integer i = 0; i < responses.size(); i++) {
  show('bare ' + i, responses[i]);
}
show('map', new Map<String, Object>{ 'r' => filled, 'e' => empty });
Holder h = new Holder();
h.response = empty;
show('class', h);
