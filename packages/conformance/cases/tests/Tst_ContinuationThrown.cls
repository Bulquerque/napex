// Continuation: what a callback throws, and callouts it makes (issue 215).
@IsTest
private class Tst_ContinuationThrown {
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


    public class Sb_RefusedException extends Exception {}

    public class Controller {
        public Object thrown() {
            throw new Sb_RefusedException('Sb refusal');
        }
        public Object dividing() {
            return 1 / 0;
        }
        public Object calling() {
            try {
                HttpResponse response = new Http().send(named('inside'));
                log.add('sent ' + response.getStatusCode() + ' ' + response.getBody());
            } catch (Exception e) {
                log.add(said(e));
            }
            log.add('callouts ' + Limits.getCallouts());
            return null;
        }
    }

    public class Mock implements HttpCalloutMock {
        public HttpResponse respond(HttpRequest request) {
            return answer(201, 'mocked ' + request.getEndpoint());
        }
    }

    public class Provider implements System.StubProvider {
        public Object handleMethodCall(Object stubbed, String method, Type returnType, List<Type> paramTypes, List<String> paramNames, List<Object> args) {
            return null;
        }
    }

    static Continuation made(String method) {
        Continuation continuation = new Continuation(60);
        continuation.continuationMethod = method;
        return continuation;
    }

    static void caught(String method) {
        try {
            Test.invokeContinuationMethod(new Controller(), made(method));
        } catch (Exception e) {
            log.add(said(e));
            log.add('line ' + e.getLineNumber());
            log.add('trace ' + e.getStackTraceString().replace('\n', ' / '));
        }
        done();
    }

    @IsTest static void uncaughtCustom() {
        Test.invokeContinuationMethod(new Controller(), made('thrown'));
    }

    @IsTest static void uncaughtBuiltIn() {
        Test.invokeContinuationMethod(new Controller(), made('dividing'));
    }

    @IsTest static void caughtCustom() {
        caught('thrown');
    }

    @IsTest static void caughtBuiltIn() {
        caught('dividing');
    }

    @IsTest static void calloutWithoutMock() {
        Test.invokeContinuationMethod(new Controller(), made('calling'));
        done();
    }

    @IsTest static void calloutWithMock() {
        Test.setMock(HttpCalloutMock.class, new Mock());
        Test.invokeContinuationMethod(new Controller(), made('calling'));
        done();
    }

    @IsTest static void uncaughtMissingMethod() {
        Test.invokeContinuationMethod(new Controller(), made('Sb_noSuchMethod'));
    }

    @IsTest static void uncaughtStub() {
        Test.invokeContinuationMethod(Test.createStub(Sb_ContinuationStubbed.class, new Provider()), made('answered'));
    }

    @IsTest static void uncaughtNullResponse() {
        Test.setContinuationResponse('Sb_Label', null);
    }

    @IsTest static void uncaughtNullRequest() {
        made('thrown').addHttpRequest(null);
    }

    @IsTest static void uncaughtNotVisible() {
        Test.invokeContinuationMethod(new Sb_ContinuationStubbed(), made('hidden'));
    }

    @IsTest static void uncaughtNullController() {
        Test.invokeContinuationMethod(null, made('thrown'));
    }

    @IsTest static void uncaughtNullContinuation() {
        Test.invokeContinuationMethod(new Controller(), null);
    }

    @IsTest static void uncaughtNullMethod() {
        Test.invokeContinuationMethod(new Controller(), made(null));
    }

    @IsTest static void uncaughtNullLabel() {
        Test.setContinuationResponse(null, answer(200, 'a'));
    }
}
