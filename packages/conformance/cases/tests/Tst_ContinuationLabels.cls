// Continuation: request labels, getRequests and the fourth request (issue 215).
@IsTest
private class Tst_ContinuationLabels {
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

    static String shape(String label) {
        return label.length() + ' ' + label.replaceAll('[0-9]', '9').replaceAll('[a-zA-Z]', 'a');
    }

    static void add(Continuation continuation, String path) {
        String label = continuation.addHttpRequest(named(path));
        log.add(path + ' ' + label + ' shape ' + shape(label) + ', callouts ' + Limits.getCallouts());
    }

    static void listed(Continuation continuation) {
        Map<String, HttpRequest> requests = continuation.getRequests();
        List<String> entries = new List<String>();
        for (String label : requests.keySet()) {
            entries.add(label + '=' + requests.get(label).getEndpoint());
        }
        log.add(requests.size() + ' ' + String.join(entries, ','));
    }

    @IsTest static void one() {
        Continuation continuation = new Continuation(60);
        listed(continuation);
        add(continuation, 'a');
        listed(continuation);
        done();
    }

    @IsTest static void threeThenTwoMore() {
        Continuation first = new Continuation(60);
        add(first, 'a');
        add(first, 'b');
        add(first, 'c');
        listed(first);
        Continuation second = new Continuation(60);
        add(second, 'd');
        add(second, 'e');
        listed(second);
        listed(first);
        Set<String> labels = new Set<String>(first.getRequests().keySet());
        labels.addAll(second.getRequests().keySet());
        log.add('distinct ' + labels.size());
        done();
    }

    @IsTest static void again() {
        add(new Continuation(60), 'a');
        add(new Continuation(60), 'a');
        done();
    }

    @IsTest static void fourth() {
        Continuation continuation = new Continuation(60);
        add(continuation, 'a');
        add(continuation, 'b');
        add(continuation, 'c');
        try {
            add(continuation, 'd');
        } catch (Exception e) {
            log.add(said(e));
        }
        listed(continuation);
        done();
    }

    @IsTest static void mapIsOwn() {
        Continuation continuation = new Continuation(60);
        add(continuation, 'a');
        Map<String, HttpRequest> requests = continuation.getRequests();
        log.add('same map ' + (requests === continuation.getRequests()));
        requests.clear();
        log.add('after clear ' + continuation.getRequests().size());
        requests.put('Sb_Label', named('z'));
        log.add('after put ' + continuation.getRequests().size());
        done();
    }

}
