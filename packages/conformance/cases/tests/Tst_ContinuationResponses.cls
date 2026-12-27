// Test.setContinuationResponse: repeated, unknown and null arguments (issue 215).
@IsTest
private class Tst_ContinuationResponses {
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

    @IsTest static void second() {
        ready(1);
        respond(controller.labels[0], answer(200, 'first'));
        respond(controller.labels[0], answer(201, 'second'));
        invoke(controller, current);
        done();
    }

    @IsTest static void unknownLabel() {
        ready(1);
        respond('Sb_Label', answer(200, 'ok'));
        done();
    }

    @IsTest static void unknownLabelAlone() {
        respond('Sb_Label', answer(200, 'ok'));
        done();
    }

    @IsTest static void nullLabel() {
        ready(1);
        respond(null, answer(200, 'ok'));
        done();
    }

    @IsTest static void nullResponse() {
        ready(1);
        respond(controller.labels[0], null);
        invoke(controller, current);
        done();
    }

    @IsTest static void emptyResponse() {
        ready(1);
        respond(controller.labels[0], new HttpResponse());
        invoke(controller, current);
        done();
    }

    @IsTest static void labelBeforeItsRequest() {
        respond('Continuation-1', answer(200, 'early'));
        ready(1);
        log.add(controller.labels[0]);
        invoke(controller, current);
        done();
    }

    @IsTest static void threeInAnyOrder() {
        ready(3);
        respond(controller.labels[2], answer(202, 'c'));
        respond(controller.labels[0], answer(200, 'a'));
        respond(controller.labels[1], answer(201, 'b'));
        invoke(controller, current);
        done();
    }

}
