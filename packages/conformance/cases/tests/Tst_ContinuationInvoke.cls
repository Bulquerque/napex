// Test.invokeContinuationMethod: missing responses, requests, arguments and method (issue 215).
@IsTest
private class Tst_ContinuationInvoke {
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
        public List<String> labels = new List<String>();

        public Object answered() {
            for (String label : labels) {
                HttpResponse response = Continuation.getResponse(label);
                log.add('callback ' + (response == null ? 'null' : response.getStatusCode() + ' ' + response.getBody()));
            }
            log.add('callouts in callback ' + Limits.getCallouts());
            return null;
        }
    }

    static Continuation current;
    static Controller controller = new Controller();

    static void ready(Integer requests) {
        current = new Continuation(60);
        current.continuationMethod = 'answered';
        for (Integer i = 0; i < requests; i++) {
            controller.labels.add(current.addHttpRequest(named('r' + i)));
        }
    }

    static void respond(String label, HttpResponse response) {
        try {
            Test.setContinuationResponse(label, response);
            log.add('set');
        } catch (Exception e) {
            log.add(said(e));
        }
    }

    static void invoke(Object target, Continuation which) {
        try {
            Object result = Test.invokeContinuationMethod(target, which);
            log.add('returned ' + result + ', callouts ' + Limits.getCallouts());
        } catch (Exception e) {
            log.add(said(e));
        }
    }

    @IsTest static void noResponse() {
        ready(1);
        invoke(controller, current);
        done();
    }

    @IsTest static void oneOfTwoResponses() {
        ready(2);
        respond(controller.labels[0], answer(200, 'a'));
        invoke(controller, current);
        done();
    }

    @IsTest static void noRequests() {
        ready(0);
        invoke(controller, current);
        done();
    }

    @IsTest static void nullController() {
        ready(1);
        respond(controller.labels[0], answer(200, 'a'));
        invoke(null, current);
        done();
    }

    @IsTest static void nullContinuation() {
        invoke(controller, null);
        done();
    }

    @IsTest static void withoutMethod() {
        ready(1);
        current.continuationMethod = null;
        respond(controller.labels[0], answer(200, 'a'));
        invoke(controller, current);
        done();
    }

    @IsTest static void missingMethod() {
        ready(1);
        current.continuationMethod = 'Sb_noSuchMethod';
        respond(controller.labels[0], answer(200, 'a'));
        invoke(controller, current);
        done();
    }

    @IsTest static void otherCase() {
        ready(1);
        current.continuationMethod = 'ANSWERED';
        respond(controller.labels[0], answer(200, 'a'));
        invoke(controller, current);
        done();
    }

    @IsTest static void invokedTwice() {
        ready(1);
        respond(controller.labels[0], answer(200, 'a'));
        invoke(controller, current);
        invoke(controller, current);
        done();
    }

}
