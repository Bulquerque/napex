// Continuation: the timeouts the constructor and the property accept (issue 215).
@IsTest
private class Tst_ContinuationTimeout {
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

    static void make(Integer timeout) {
        try {
            Continuation continuation = new Continuation(timeout);
            log.add(timeout + ' made, reads ' + continuation.timeout);
        } catch (Exception e) {
            log.add(timeout + ' ' + said(e));
        }
    }

    static void set(Integer timeout) {
        Continuation continuation = new Continuation(60);
        try {
            continuation.timeout = timeout;
            log.add('set ' + timeout + ', reads ' + continuation.timeout);
            String label = continuation.addHttpRequest(named('a'));
            log.add('added');
        } catch (Exception e) {
            log.add('set ' + timeout + ' ' + said(e));
        }
    }

    @IsTest static void oneAndUp() {
        make(1);
        make(60);
        make(120);
        done();
    }

    @IsTest static void zero() {
        make(0);
        done();
    }

    @IsTest static void over() {
        make(121);
        done();
    }

    @IsTest static void negative() {
        make(-1);
        done();
    }

    @IsTest static void nothing() {
        make(null);
        done();
    }

    @IsTest static void setInside() {
        set(1);
        set(120);
        done();
    }

    @IsTest static void setZero() {
        set(0);
        done();
    }

    @IsTest static void setOver() {
        set(121);
        done();
    }

    @IsTest static void setNegative() {
        set(-1);
        done();
    }

    @IsTest static void setNull() {
        set(null);
        done();
    }

}
