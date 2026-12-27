// Continuation: a Continuation in a Queueable the test started (issue 215).
@IsTest
private class Tst_ContinuationQueueable {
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


    public class Controller {
        public String label;
        public Object answered() {
            log.add('callback ' + Continuation.getResponse(label)?.getBody());
            return 'done';
        }
    }

    public class Reading implements Queueable {
        String earlier;
        public Reading(String earlier) {
            this.earlier = earlier;
        }
        public void execute(QueueableContext context) {
            log.add('label ' + new Continuation(60).addHttpRequest(named('job')));
            log.add('earlier ' + Continuation.getResponse(earlier)?.getBody());
            log.add('made up ' + Continuation.getResponse('Sb_Before')?.getBody());
            done();
        }
    }

    public class Invoking implements Queueable {
        public void execute(QueueableContext context) {
            try {
                Continuation continuation = new Continuation(60);
                continuation.continuationMethod = 'answered';
                Controller controller = new Controller();
                controller.label = continuation.addHttpRequest(named('job'));
                Test.setContinuationResponse(controller.label, answer(200, 'in job'));
                log.add('returned ' + Test.invokeContinuationMethod(controller, continuation));
            } catch (Exception e) {
                log.add(said(e));
            }
            done();
        }
    }

    public class Setting implements Queueable {
        public void execute(QueueableContext context) {
            Test.setContinuationResponse('Sb_FromJob', answer(200, 'set in job'));
        }
    }

    @IsTest static void reads() {
        String earlier = new Continuation(60).addHttpRequest(named('test'));
        Test.setContinuationResponse(earlier, answer(200, 'for the request'));
        Test.setContinuationResponse('Sb_Before', answer(200, 'before startTest'));
        Test.startTest();
        System.enqueueJob(new Reading(earlier));
        Test.stopTest();
    }

    @IsTest static void invokes() {
        Test.startTest();
        System.enqueueJob(new Invoking());
        Test.stopTest();
    }

    @IsTest static void setsForTheTest() {
        Test.startTest();
        System.enqueueJob(new Setting());
        Test.stopTest();
        log.add('after stopTest ' + Continuation.getResponse('Sb_FromJob')?.getBody());
        done();
    }
}
