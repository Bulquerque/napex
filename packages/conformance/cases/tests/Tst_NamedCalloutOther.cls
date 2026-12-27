// callout: in a WebServiceMock and in a Continuation (card 175 Q93).
@IsTest
private class Tst_NamedCalloutOther {
    static List<String> log = new List<String>();

    static String said(Exception e) {
        return e.getTypeName() + ': ' + e.getMessage();
    }

    static void done() {
        System.assert(false, 'R: ' + String.join(log, ' | '));
    }

    public class Spy implements HttpCalloutMock {
        public HttpResponse respond(HttpRequest request) {
            log.add('mock got ' + request.getMethod() + ' ' + request.getEndpoint());
            HttpResponse response = new HttpResponse();
            response.setStatusCode(200);
            response.setBody('ok');
            return response;
        }
    }

    static void call(String endpoint) {
        HttpRequest request = new HttpRequest();
        try {
            request.setEndpoint(endpoint);
            request.setMethod('GET');
            HttpResponse response = new Http().send(request);
            log.add('status ' + response.getStatusCode() + ', callouts ' + Limits.getCallouts());
        } catch (Exception e) {
            log.add(said(e) + ', callouts ' + Limits.getCallouts());
        }
    }

    public class Stub {
        public String endpoint_x;
    }
    public class Req {}
    public class Resp {}

    public class Soap implements WebServiceMock {
        public void doInvoke(Object stub, Object request, Map<String, Object> response, String endpoint, String soapAction, String requestName, String responseNS, String responseName, String responseType) {
            log.add('mock got ' + endpoint + ', stub ' + ((Stub) stub).endpoint_x);
            response.put('response_x', new Resp());
        }
    }

    static void soap(String endpoint) {
        Test.setMock(WebServiceMock.class, new Soap());
        Stub stub = new Stub();
        stub.endpoint_x = endpoint;
        try {
            WebServiceCallout.invoke(stub, new Req(), new Map<String, Resp>(), new String[]{ stub.endpoint_x, 'sa', 'rq', 'rqns', 'ns', 'rn', 'Tst_NamedCalloutOther.Resp' });
            log.add('invoked, callouts ' + Limits.getCallouts());
        } catch (Exception e) {
            log.add(said(e) + ', callouts ' + Limits.getCallouts());
        }
    }

    public class Controller {
        public String label;

        public Object answered() {
            HttpResponse response = Continuation.getResponse(label);
            log.add('callback ' + response.getStatusCode() + ' ' + response.getBody());
            return null;
        }
    }

    static void continued(String endpoint) {
        try {
            Continuation continuation = new Continuation(60);
            continuation.continuationMethod = 'answered';
            HttpRequest request = new HttpRequest();
            request.setMethod('GET');
            request.setEndpoint(endpoint);
            String label = continuation.addHttpRequest(request);
            log.add('added ' + continuation.getRequests().get(label).getEndpoint());
            HttpResponse response = new HttpResponse();
            response.setStatusCode(200);
            response.setBody('ok');
            Test.setContinuationResponse(label, response);
            Controller controller = new Controller();
            controller.label = label;
            Test.invokeContinuationMethod(controller, continuation);
            log.add('callouts ' + Limits.getCallouts());
        } catch (Exception e) {
            log.add(said(e));
        }
    }

    @IsTest static void soapKnown() {
        soap('callout:Sb_NamedFull/soap?q=1');
        soap('callout:sb_namedfull/soap');
        done();
    }

    @IsTest static void soapUnknown() {
        soap('callout:Sb_Missing/soap');
        done();
    }

    @IsTest static void soapDisabled() {
        soap('callout:Sb_NamedOff/soap');
        done();
    }

    @IsTest static void continuationKnown() {
        continued('callout:Sb_NamedFull/later?q=1');
        done();
    }

    @IsTest static void continuationUnknown() {
        continued('callout:Sb_Missing/later');
        done();
    }

    @IsTest static void continuationDisabled() {
        continued('callout:Sb_NamedOff/later');
        done();
    }
}
