// Continuation: timeout and continuationMethod read back, and a callback that takes an Object (issue 215).
@IsTest
private class Tst_ContinuationState {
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
        public Continuation owner;

        public Object answered() {
            log.add('callback method ' + owner.continuationMethod + ', timeout ' + owner.timeout);
            return null;
        }

        public Object taking(Object state) {
            log.add('taking ' + state);
            return null;
        }
    }

    static void read(Continuation continuation) {
        log.add('timeout ' + continuation.timeout + ', method ' + continuation.continuationMethod);
    }

    static void handed(String method) {
        Continuation continuation = new Continuation(30);
        List<String> state = new List<String>{ 'x' };
                continuation.continuationMethod = method;
        continuation.state = 'Sb state';
        Controller controller = new Controller();
        controller.owner = continuation;
        String label = continuation.addHttpRequest(named('a'));
        Test.setContinuationResponse(label, answer(200, 'ok'));
        try {
            Test.invokeContinuationMethod(controller, continuation);
        } catch (Exception e) {
            log.add(said(e));
        }
    }

    @IsTest static void readBack() {
        Continuation continuation = new Continuation(30);
        read(continuation);
        continuation.continuationMethod = 'Sb_noSuchMethod';
        continuation.state = 'Sb state';
        read(continuation);
        continuation.continuationMethod = null;
        continuation.timeout = 90;
        read(continuation);
        done();
    }

    @IsTest static void inCallback() {
        handed('answered');
        done();
    }

    @IsTest static void asParameter() {
        handed('taking');
        done();
    }

}
