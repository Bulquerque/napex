// Continuation: more requests than three, and writing to the getRequests map (issue 215).
@IsTest
private class Tst_ContinuationMany {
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

    @IsTest static void four() {
        ready(4);
        for (Integer i = 0; i < 4; i++) {
            respond(current.getRequests().isEmpty() ? null : controller.labels[i], answer(200, 'r' + i));
        }
        invoke(controller, current);
        done();
    }

    @IsTest static void ten() {
        ready(10);
        log.add('size ' + current.getRequests().size() + ', last ' + controller.labels[9]);
        done();
    }

    @IsTest static void mapPut() {
        ready(1);
        try {
            current.getRequests().put('Sb_Label', named('z'));
            log.add('put');
        } catch (Exception e) {
            log.add(said(e));
        }
        done();
    }

    @IsTest static void mapRemove() {
        ready(1);
        try {
            current.getRequests().remove(controller.labels[0]);
            log.add('removed, size ' + current.getRequests().size());
        } catch (Exception e) {
            log.add(said(e));
        }
        done();
    }

}
