// Continuation: a Test.createStub instance as the controller (issue 215).
@IsTest
private class Tst_ContinuationStub {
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


    public class Provider implements System.StubProvider {
        public Object handleMethodCall(Object stubbed, String method, Type returnType, List<Type> paramTypes, List<String> paramNames, List<Object> args) {
            log.add('stub ' + method + ' ' + returnType + ' ' + args);
            return returnType == null ? null : 'from stub';
        }
    }

    static void run(String method) {
        Object target = Test.createStub(Sb_ContinuationStubbed.class, new Provider());
        Continuation continuation = new Continuation(60);
        continuation.continuationMethod = method;
        continuation.state = 'Sb state';
        Test.setContinuationResponse(continuation.addHttpRequest(named('a')), answer(200, 'ok'));
        try {
            log.add('returned ' + Test.invokeContinuationMethod(target, continuation));
        } catch (Exception e) {
            log.add(said(e));
        }
        log.add('real [' + Sb_ContinuationStubbed.ran + ']');
        done();
    }

    @IsTest static void publicMethod() {
        run('answered');
    }

    @IsTest static void otherCase() {
        run('ANSWERED');
    }

    @IsTest static void voidMethod() {
        run('nothing');
    }

    @IsTest static void privateMethod() {
        run('hidden');
    }

    @IsTest static void testVisibleMethod() {
        run('seen');
    }

    @IsTest static void staticMethod() {
        run('fixed');
    }

    @IsTest static void missingMethod() {
        run('Sb_noSuchMethod');
    }
}
