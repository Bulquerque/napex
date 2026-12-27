// Continuation: the label counter and responses across test methods (issue 215).
@IsTest
private class Tst_ContinuationCounter {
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

    @IsTest static void a_first() {
        ready(0);
        current = new Continuation(60);
        ready(2);
        log.add(String.join(controller.labels, ','));
        respond(controller.labels[0], answer(200, 'from a_first'));
        respond('Sb_Early', answer(200, 'early'));
        done();
    }

    @IsTest static void b_next() {
        log.add(String.valueOf(Continuation.getResponse('Continuation-1')?.getBody()));
        log.add(String.valueOf(Continuation.getResponse('Sb_Early')?.getBody()));
        Test.startTest();
        ready(1);
        Test.stopTest();
        ready(1);
        log.add(String.join(controller.labels, ','));
        done();
    }

    @IsTest static void c_early() {
        ready(1);
        Integer last = Integer.valueOf(controller.labels[0].substringAfter('-'));
        String next = 'Continuation-' + (last + 1);
        respond(next, answer(200, 'set before its request'));
        respond('Sb_Own', answer(200, 'under a made-up label'));
        log.add(Continuation.getResponse('Sb_Own').getBody());
        controller.labels.clear();
        ready(1);
        log.add('label is next ' + (controller.labels[0] == next));
        invoke(controller, current);
        done();
    }

}
