// Continuation: what addHttpRequest refuses (issue 215).
@IsTest
private class Tst_ContinuationAdd {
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

    static void added(HttpRequest request) {
        Continuation continuation = new Continuation(60);
        try {
            String label = continuation.addHttpRequest(request);
            log.add('added ' + continuation.getRequests().get(label)?.getEndpoint() + ', callouts ' + Limits.getCallouts());
        } catch (Exception e) {
            log.add(said(e));
        }
        log.add('size ' + continuation.getRequests().size());
    }

    @IsTest static void nothing() {
        added(null);
        done();
    }

    @IsTest static void httpsWithoutRemoteSite() {
        added(get('https://sb-none.example.com/a'));
        done();
    }

    @IsTest static void httpsOfRemoteSite() {
        added(get('https://www.apexdevnet.com/a'));
        done();
    }

    @IsTest static void httpOfRemoteSite() {
        added(get('http://www.apexdevnet.com/a'));
        done();
    }

    @IsTest static void upperCaseScheme() {
        added(get('CALLOUT:Sb_NamedFull/a'));
        done();
    }

    @IsTest static void noUrl() {
        added(get('sb not a url'));
        done();
    }

    @IsTest static void emptyRequest() {
        added(new HttpRequest());
        done();
    }

    @IsTest static void noMethod() {
        HttpRequest request = new HttpRequest();
        request.setEndpoint('callout:Sb_NamedFull/a');
        added(request);
        done();
    }

    @IsTest static void afterDml() {
        insert new Account(Name = 'Sb');
        added(named('a'));
        done();
    }

}
