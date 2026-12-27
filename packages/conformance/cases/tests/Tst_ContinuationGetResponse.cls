// Continuation.getResponse: outside the callback, unknown and foreign labels (issue 215).
@IsTest
private class Tst_ContinuationGetResponse {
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

    public class Controller {
        public List<String> ask = new List<String>();

        public Object answered() {
            for (String label : ask) {
                try {
                    HttpResponse response = Continuation.getResponse(label);
                    log.add(response == null ? 'null' : response.getBody() + ' same ' + (response === Continuation.getResponse(label)));
                } catch (Exception e) {
                    log.add(said(e));
                }
            }
            return null;
        }
    }

    static void outside(String label) {
        try {
            HttpResponse response = Continuation.getResponse(label);
            log.add(response == null ? 'null' : response.getStatusCode() + ' ' + response.getBody());
        } catch (Exception e) {
            log.add(said(e));
        }
    }

    static Continuation one(String path) {
        Continuation continuation = new Continuation(60);
        continuation.continuationMethod = 'answered';
        String label = continuation.addHttpRequest(named(path));
        return continuation;
    }

    static String labelOf(Continuation continuation) {
        return new List<String>(continuation.getRequests().keySet())[0];
    }

    static void asked(Continuation continuation, String label) {
        Controller controller = new Controller();
        controller.ask.add(label);
        try {
            Test.invokeContinuationMethod(controller, continuation);
        } catch (Exception e) {
            log.add(said(e));
        }
    }

    @IsTest static void beforeAResponse() {
        outside(labelOf(one('a')));
        done();
    }

    @IsTest static void beforeTheCallback() {
        String label = labelOf(one('a'));
        HttpResponse mine = answer(200, 'ok');
        Test.setContinuationResponse(label, mine);
        outside(label);
        done();
    }

    @IsTest static void afterTheCallback() {
        Continuation continuation = one('a');
        String label = labelOf(continuation);
        Test.setContinuationResponse(label, answer(200, 'ok'));
        asked(continuation, label);
        outside(label);
        done();
    }

    @IsTest static void unknownOutside() {
        outside('Sb_Label');
        done();
    }

    @IsTest static void nullOutside() {
        outside(null);
        done();
    }

    @IsTest static void unknownInCallback() {
        Continuation continuation = one('a');
        Test.setContinuationResponse(labelOf(continuation), answer(200, 'ok'));
        asked(continuation, 'Sb_Label');
        done();
    }

    @IsTest static void nullInCallback() {
        Continuation continuation = one('a');
        Test.setContinuationResponse(labelOf(continuation), answer(200, 'ok'));
        asked(continuation, null);
        done();
    }

    @IsTest static void anotherContinuation() {
        Continuation first = one('a');
        Continuation second = one('b');
        Test.setContinuationResponse(labelOf(first), answer(200, 'first'));
        Test.setContinuationResponse(labelOf(second), answer(200, 'second'));
        asked(first, labelOf(second));
        done();
    }

    @IsTest static void anotherWithoutResponse() {
        Continuation first = one('a');
        Continuation second = one('b');
        Test.setContinuationResponse(labelOf(first), answer(200, 'first'));
        asked(first, labelOf(second));
        done();
    }

    @IsTest static void sameObject() {
        Continuation continuation = one('a');
        HttpResponse mine = answer(200, 'ok');
        Test.setContinuationResponse(labelOf(continuation), mine);
        mine.setBody('changed after set');
        asked(continuation, labelOf(continuation));
        done();
    }

}
