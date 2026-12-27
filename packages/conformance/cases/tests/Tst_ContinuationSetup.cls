// Continuation: a Continuation used in @TestSetup (issue 215).
@IsTest
private class Tst_ContinuationSetup {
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


    @TestSetup static void setup() {
        Continuation continuation = new Continuation(60);
        String first = continuation.addHttpRequest(named('a'));
        String second = continuation.addHttpRequest(named('b'));
        Test.setContinuationResponse(first, answer(200, 'from setup'));
        Test.setContinuationResponse('Sb_Setup', answer(200, 'made up in setup'));
    }

    static void look() {
        log.add('first ' + Continuation.getResponse('Continuation-1')?.getBody());
        log.add('made up ' + Continuation.getResponse('Sb_Setup')?.getBody());
        String label = new Continuation(60).addHttpRequest(named('c'));
        log.add('label ' + label);
        Test.setContinuationResponse(label, answer(200, 'in method'));
        log.add(Continuation.getResponse(label).getBody());
        done();
    }

    @IsTest static void a_first() {
        look();
    }

    @IsTest static void b_next() {
        look();
    }
}
