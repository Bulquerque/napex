// Which callout: names a test with a mock accepts (card 175 Q89, Q94).
@IsTest
private class Tst_NamedCalloutNames {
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

    @IsTest static void unknown() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        call('callout:Sb_Missing/path');
        done();
    }

    @IsTest static void disabled() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        call('callout:Sb_NamedOff/path');
        done();
    }

    @IsTest static void emptyName() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        call('callout:');
        done();
    }

    @IsTest static void emptyNameWithPath() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        call('callout:/path');
        done();
    }

    @IsTest static void otherCase() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        call('callout:sb_NAMEDFULL/Path');
        done();
    }

    @IsTest static void schemeUpperCase() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        call('CALLOUT:Sb_NamedFull/path');
        done();
    }

    @IsTest static void noSlashQuery() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        call('callout:Sb_NamedFull?q=1');
        done();
    }

    @IsTest static void spaceInName() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        call('callout:Sb NamedFull/path');
        done();
    }

    @IsTest static void spaceInPath() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        call('callout:Sb_NamedFull/a b');
        done();
    }

    @IsTest static void withoutMockKnown() {
        call('callout:Sb_NamedFull/path');
        done();
    }

    @IsTest static void withoutMockUnknown() {
        call('callout:Sb_Missing/path');
        done();
    }

    @IsTest(SeeAllData=true) static void unknownSeeingAllData() {
        Test.setMock(HttpCalloutMock.class, new Spy());
        call('callout:Sb_Missing/path');
        call('callout:Sb_NamedOff/path');
        done();
    }
}
