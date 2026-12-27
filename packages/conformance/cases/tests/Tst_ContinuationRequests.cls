// Continuation: whether an added request is copied (issue 215).
@IsTest
private class Tst_ContinuationRequests {
    static List<String> log = new List<String>();

    static String said(Exception e) {
        return e.getTypeName() + ': ' + e.getMessage();
    }

    static void done() {
        System.assert(false, 'R: ' + String.join(log, ' | '));
    }

    static HttpRequest get(String endpoint) {
        HttpRequest request = new HttpRequest();
        request.setMethod('GET');
        request.setEndpoint(endpoint);
        return request;
    }

    static HttpRequest named(String path) {
        return get('callout:Sb_NamedFull/' + path);
    }

    static HttpResponse answer(Integer status, String body) {
        HttpResponse response = new HttpResponse();
        response.setStatusCode(status);
        response.setBody(body);
        return response;
    }

    @IsTest static void changedAfterAdd() {
        Continuation continuation = new Continuation(60);
        HttpRequest request = named('a');
        request.setTimeout(1000);
        String label = continuation.addHttpRequest(request);
        request.setEndpoint('callout:Sb_NamedFull/changed');
        request.setMethod('POST');
        request.setHeader('Sb-Header', 'late');
        HttpRequest held = continuation.getRequests().get(label);
        log.add(held.getEndpoint() + ' ' + held.getMethod() + ' ' + held.getHeader('Sb-Header'));
        log.add('=== added ' + (held === request) + ', == added ' + (held == request));
        log.add('=== next read ' + (held === continuation.getRequests().get(label)));
        held.setEndpoint('callout:Sb_NamedFull/through-held');
        log.add('after set on held: read ' + continuation.getRequests().get(label).getEndpoint() + ', original ' + request.getEndpoint());
        done();
    }

    @IsTest static void sameRequestTwice() {
        Continuation continuation = new Continuation(60);
        HttpRequest request = named('a');
        String first = continuation.addHttpRequest(request);
        request.setEndpoint('callout:Sb_NamedFull/b');
        String second = continuation.addHttpRequest(request);
        log.add('labels equal ' + (first == second) + ', size ' + continuation.getRequests().size());
        log.add(continuation.getRequests().get(first).getEndpoint() + ' ' + continuation.getRequests().get(second).getEndpoint());
        done();
    }

}
