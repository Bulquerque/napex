// Whether access to the principal matters to a mocked callout (card 175 Q90).
@IsTest
private class Tst_NamedCalloutAccess {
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

    static User minimum(String suffix, Boolean withAccess) {
        Profile p = [SELECT Id FROM Profile WHERE Name = 'Minimum Access - Salesforce'];
        User u = new User(LastName = 'Callout', Alias = 'callout', Email = 'callout@example.com', Username = 'callout.' + suffix + '@example.com.sbx', ProfileId = p.Id, TimeZoneSidKey = 'Europe/Copenhagen', LocaleSidKey = 'en_US', EmailEncodingKey = 'UTF-8', LanguageLocaleKey = 'en_US');
        System.runAs(new User(Id = UserInfo.getUserId())) {
            insert u;
            if (withAccess) insert new PermissionSetAssignment(AssigneeId = u.Id, PermissionSetId = [SELECT Id FROM PermissionSet WHERE Name = 'Sb_CredAccess'].Id);
        }
        return u;
    }

    static void callAs(Boolean withAccess) {
        Test.setMock(HttpCalloutMock.class, new Spy());
        User caller = minimum(String.valueOf(withAccess), withAccess);
        Test.startTest();
        System.runAs(caller) {
            call('callout:Sb_NamedFull/path');
            call('callout:Sb_NamedBare/path');
        }
        done();
    }

    @IsTest static void withoutAccess() {
        callAs(false);
    }

    @IsTest static void withAccess() {
        callAs(true);
    }

    @IsTest(SeeAllData=true) static void withoutAccessSeeingAllData() {
        callAs(false);
    }
}
