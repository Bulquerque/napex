// Continuation: how many requests one Continuation takes (issue 215).
@IsTest
private class Tst_ContinuationLimit {
    static List<String> log = new List<String>();

    static String said(Exception e) {
        return e.getTypeName() + ': ' + e.getMessage();
    }

    static void done() {
        System.assert(false, 'R: ' + String.join(log, ' | '));
    }

    static HttpRequest named(String path) {
        HttpRequest request = new HttpRequest();
        request.setMethod('GET');
        request.setEndpoint('callout:Sb_NamedFull/' + path);
        return request;
    }

    static HttpResponse answer(Integer status, String body) {
        HttpResponse response = new HttpResponse();
        response.setStatusCode(status);
        response.setBody(body);
        return response;
    }


    static void add(Integer count) {
        Continuation continuation = new Continuation(60);
        List<String> labels = new List<String>();
        try {
            for (Integer i = 0; i < count; i++) {
                labels.add(continuation.addHttpRequest(named('r' + i)));
            }
        } catch (Exception e) {
            log.add(said(e));
        }
        log.add('added ' + labels.size() + ', size ' + continuation.getRequests().size() + ', callouts ' + Limits.getCallouts());
        if (!labels.isEmpty()) {
            log.add(labels[0] + ' to ' + labels[labels.size() - 1]);
        }
        done();
    }

    @IsTest static void eleven() {
        add(11);
    }

    @IsTest static void fifty() {
        add(50);
    }

    @IsTest static void hundredAndOne() {
        add(101);
    }
}
