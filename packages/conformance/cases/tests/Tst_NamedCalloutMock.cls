// What an HttpCalloutMock is given for a callout: endpoint (card 175 Q88).
@IsTest
private class Tst_NamedCalloutMock {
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

    public class Full implements HttpCalloutMock {
        public HttpResponse respond(HttpRequest request) {
            log.add(request.getMethod() + ' ' + request.getEndpoint());
            log.add('body ' + request.getBody());
            for (String name : new List<String>{ 'Authorization', 'X-Sb-First', 'X-Sb-Second', 'X-Sb-Outer', 'X-Sb-Inner', 'X-Sb-Password', 'X-Sb-Token', 'Host' }) {
                log.add(name + '=' + request.getHeader(name));
            }
            log.add(String.valueOf(request));
            HttpResponse response = new HttpResponse();
            response.setStatusCode(200);
            return response;
        }
    }

    static void full(String endpoint) {
        Test.setMock(HttpCalloutMock.class, new Full());
        HttpRequest request = new HttpRequest();
        request.setEndpoint(endpoint);
        request.setMethod('POST');
        request.setHeader('X-Sb-Password', '{!$Credential.Password}');
        request.setHeader('X-Sb-Token', '{!$Credential.Sb_CredCustom.token}');
        request.setBody('{!$Credential.Username} {!$Credential.Sb_CredCustom.token}');
        try {
            log.add('status ' + new Http().send(request).getStatusCode() + ', callouts ' + Limits.getCallouts());
        } catch (Exception e) {
            log.add(said(e));
        }
        log.add('after ' + request.getEndpoint());
        done();
    }

    @IsTest static void allowsMergeFields() {
        full('callout:Sb_NamedFull/path?q=1');
    }

    @IsTest static void basicWithoutOptions() {
        full('callout:Sb_NamedBare/path?q=1');
    }

    @IsTest static void legacy() {
        full('callout:Sb_NamedLegacy/more?q=1');
    }

    @IsTest(SeeAllData=true) static void seeingAllData() {
        full('callout:Sb_NamedFull/path?q=1');
    }
}
