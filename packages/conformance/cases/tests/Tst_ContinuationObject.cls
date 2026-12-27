// Continuation: the Continuation as an object, its requests copied and an empty label (issue 215).
@IsTest
private class Tst_ContinuationObject {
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


    @IsTest static void clonedMap() {
        Continuation continuation = new Continuation(60);
        String label = continuation.addHttpRequest(named('a'));
        Map<String, HttpRequest> copied = continuation.getRequests().clone();
        try {
            copied.put('Sb_Label', named('z'));
            copied.remove(label);
            log.add('copy ' + copied.keySet() + ', held ' + continuation.getRequests().size());
        } catch (Exception e) {
            log.add(said(e));
        }
        done();
    }

    @IsTest static void emptyLabel() {
        try {
            Test.setContinuationResponse('', answer(200, 'empty'));
            log.add('set ' + Continuation.getResponse('')?.getBody());
        } catch (Exception e) {
            log.add(said(e));
        }
        done();
    }

    @IsTest static void equality() {
        Continuation first = new Continuation(60);
        Continuation second = new Continuation(60);
        Continuation same = first;
        log.add('== same ' + (first == same) + ', == other ' + (first == second));
        log.add('equals same ' + first.equals(same) + ', equals other ' + first.equals(second));
        log.add('hashCode same ' + (first.hashCode() == same.hashCode()) + ', other ' + (first.hashCode() == second.hashCode()));
        first.addHttpRequest(named('a'));
        log.add('after a request == ' + (first == second) + ', hashCode unchanged ' + (first.hashCode() == same.hashCode()));
        Object nothing = null;
        Object word = 'x';
        log.add('equals null ' + first.equals(nothing) + ', equals a String ' + first.equals(word));
        Integer before = first.hashCode();
        first.continuationMethod = 'answered';
        first.timeout = 30;
        log.add('after writes hashCode unchanged ' + (first.hashCode() == before));
        done();
    }

    @IsTest static void timeoutAdded() {
        Continuation continuation = new Continuation(60);
        continuation.timeout += 500;
        log.add('timeout ' + continuation.timeout);
        continuation.timeout++;
        log.add('timeout ' + continuation.timeout);
        done();
    }

    @IsTest static void text() {
        Continuation continuation = new Continuation(60);
        log.add('' + continuation);
        continuation.continuationMethod = 'answered';
        continuation.state = 'Sb state';
        continuation.addHttpRequest(named('a'));
        log.add('' + continuation);
        done();
    }

    @IsTest static void serialized() {
        Continuation continuation = new Continuation(60);
        continuation.continuationMethod = 'answered';
        continuation.state = 'Sb state';
        continuation.addHttpRequest(named('a'));
        try {
            log.add(JSON.serialize(continuation));
        } catch (Exception e) {
            log.add(said(e));
        }
        done();
    }
}
