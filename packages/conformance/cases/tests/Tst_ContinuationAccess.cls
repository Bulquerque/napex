// Continuation: controllers named by their type, and callbacks by their access (issue 215).
@IsTest
global class Tst_ContinuationAccess {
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


    global class Globals {
        global Object opened() {
            return 'global ran';
        }
    }

    public virtual class Controller {
        public Object shown() {
            return 'public ran';
        }
        protected Object guarded() {
            return 'protected ran';
        }
        @TestVisible private Object seen() {
            return 'testVisible ran';
        }
        private Object hidden() {
            return 'private ran';
        }
    }

    public class Statics {}

    private static Object secret() {
        return 'private static ran';
    }

    static void run(Object target, String method) {
        Continuation continuation = new Continuation(60);
        continuation.continuationMethod = method;
        try {
            log.add(method + ' returned ' + Test.invokeContinuationMethod(target, continuation));
        } catch (Exception e) {
            log.add(method + ' ' + said(e));
        }
    }

    @IsTest static void instanceMethodOnType() {
        run(Controller.class, 'shown');
        done();
    }

    @IsTest static void privateStaticOnType() {
        run(Tst_ContinuationAccess.class, 'secret');
        done();
    }

    @IsTest static void privateStaticOnInstance() {
        run(new Tst_ContinuationAccess(), 'secret');
        done();
    }

    @IsTest static void unknownOnType() {
        run(Controller.class, 'Sb_noSuchMethod');
        done();
    }

    @IsTest static void testVisibleInner() {
        run(new Controller(), 'seen');
        done();
    }

    @IsTest static void testVisibleTopLevel() {
        run(new Sb_ContinuationStubbed(), 'seen');
        log.add('real [' + Sb_ContinuationStubbed.ran + ']');
        done();
    }

    @IsTest static void privateTopLevel() {
        run(new Sb_ContinuationStubbed(), 'hidden');
        done();
    }

    @IsTest static void protectedMethod() {
        run(new Controller(), 'guarded');
        done();
    }

    @IsTest static void globalMethod() {
        run(new Globals(), 'opened');
        done();
    }
}
