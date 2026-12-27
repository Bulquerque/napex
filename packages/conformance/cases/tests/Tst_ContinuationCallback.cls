// Continuation: the callback methods Test.invokeContinuationMethod runs (issue 215).
@IsTest
private class Tst_ContinuationCallback {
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

    public class Sb_RefusedException extends Exception {}

    public class Controller {
        public Continuation owner;
        public String label;
        public Continuation next;

        public String text() {
            return 'done ' + Continuation.getResponse(label).getBody();
        }
        public void nothing() {
            log.add('void ran');
        }
        public Object taking(Object state) {
            log.add('taking ' + state);
            return state;
        }
        public Object typed(String state) {
            log.add('typed ' + state);
            return state;
        }
        public Object labelled(List<String> labels, Object state) {
            log.add('labelled ' + labels + ' ' + state);
            return labels.size();
        }
        public Object both() {
            log.add('both none');
            return null;
        }
        public Object both(Object state) {
            log.add('both state');
            return null;
        }
        private Object hidden() {
            log.add('hidden ran');
            return null;
        }
        public Object thrown() {
            Sb_RefusedException refused = new Sb_RefusedException();
            refused.setMessage('Sb refusal');
            throw refused;
        }
        public Object dividing() {
            return 1 / 0;
        }
        public Object adding() {
            String added = owner.addHttpRequest(named('again'));
            log.add('added in callback ' + added + ', size ' + owner.getRequests().size());
            return null;
        }
        public Object chaining() {
            next = new Continuation(60);
            next.continuationMethod = 'text';
            label = next.addHttpRequest(named('chained'));
            log.add('chained ' + label);
            return next;
        }
    }

    public static Object fixed() {
        log.add('static ran');
        return 'static';
    }

    static Controller controller = new Controller();

    static Continuation run(Object target, String method) {
        Continuation continuation = new Continuation(60);
        continuation.continuationMethod = method;
        continuation.state = 'Sb state';
        controller.owner = continuation;
        controller.label = continuation.addHttpRequest(named('a'));
        Test.setContinuationResponse(controller.label, answer(200, 'ok'));
        try {
            Object result = Test.invokeContinuationMethod(target, continuation);
            log.add('returned ' + (result === controller.next && result != null ? 'the next continuation' : String.valueOf(result)));
        } catch (Exception e) {
            log.add(said(e) + (e.getCause() == null ? '' : ' cause ' + said(e.getCause())));
        }
        return continuation;
    }

    @IsTest static void returnsValue() {
        run(controller, 'text');
        done();
    }

    @IsTest static void returnsVoid() {
        run(controller, 'nothing');
        done();
    }

    @IsTest static void takesState() {
        run(controller, 'taking');
        done();
    }

    @IsTest static void takesString() {
        run(controller, 'typed');
        done();
    }

    @IsTest static void takesLabelsAndState() {
        run(controller, 'labelled');
        done();
    }

    @IsTest static void overloaded() {
        run(controller, 'both');
        done();
    }

    @IsTest static void privateMethod() {
        run(controller, 'hidden');
        done();
    }

    @IsTest static void throwsCustom() {
        run(controller, 'thrown');
        done();
    }

    @IsTest static void throwsBuiltIn() {
        run(controller, 'dividing');
        done();
    }

    @IsTest static void addsRequest() {
        run(controller, 'adding');
        done();
    }

    @IsTest static void chains() {
        run(controller, 'chaining');
        Test.setContinuationResponse(controller.label, answer(200, 'chained ok'));
        log.add('returned ' + Test.invokeContinuationMethod(controller, controller.next));
        done();
    }

    @IsTest static void staticOnInstance() {
        run(new Tst_ContinuationCallback(), 'fixed');
        done();
    }

    @IsTest static void staticOnType() {
        run(Tst_ContinuationCallback.class, 'fixed');
        done();
    }

}
