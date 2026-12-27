// Continuation in anonymous Apex, outside any test (issue 215).
try {
    Continuation c = new Continuation(60);
    System.debug('made ' + c.timeout);
    HttpRequest request = new HttpRequest();
    request.setMethod('GET');
    request.setEndpoint('callout:Sb_NamedFull/a');
    String label = c.addHttpRequest(request);
    System.debug(label + ' ' + c.getRequests().size() + ' callouts ' + Limits.getCallouts());
    try {
        HttpResponse response = Continuation.getResponse(label);
        System.debug(response == null ? 'null' : String.valueOf(response.getStatusCode()));
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
