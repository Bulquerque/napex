// Whether publishing an event leaves work pending for a callout, and what System.runAs counts.
// Observations are reported through Assert.fail so the recording carries them in the method's message.
@IsTest
private class Tst_PublishThenCallout {
    class Mock implements HttpCalloutMock {
        public HttpResponse respond(HttpRequest request) {
            HttpResponse response = new HttpResponse();
            response.setBody('mocked');
            return response;
        }
    }

    static String callout() {
        try {
            HttpRequest request = new HttpRequest();
            request.setEndpoint('https://example.com');
            request.setMethod('GET');
            return new Http().send(request).getBody();
        } catch (Exception e) {
            return e.getTypeName() + ': ' + e.getMessage();
        }
    }

    @IsTest
    static void nothingBefore() {
        Test.setMock(HttpCalloutMock.class, new Mock());
        Assert.fail(callout());
    }

    @IsTest
    static void afterPublish() {
        Test.setMock(HttpCalloutMock.class, new Mock());
        EventBus.publish(new Sb_Event2__e(Note__c = 'a'));
        Assert.fail(callout());
    }

    @IsTest
    static void afterImmediatePublish() {
        Test.setMock(HttpCalloutMock.class, new Mock());
        EventBus.publish(new Sb_Imm__e(Note__c = 'a'));
        Assert.fail(callout());
    }

    @IsTest
    static void afterPublishBeforeStartTest() {
        Test.setMock(HttpCalloutMock.class, new Mock());
        EventBus.publish(new Sb_Event2__e(Note__c = 'a'));
        Test.startTest();
        Assert.fail(callout());
    }

    @IsTest
    static void runAsCounts() {
        Integer before = Limits.getDmlStatements();
        User me = [SELECT Id FROM User WHERE Id = :UserInfo.getUserId()];
        Integer within;
        System.runAs(me) {
            within = Limits.getDmlStatements();
        }
        Integer after = Limits.getDmlStatements();
        System.runAs(me) {
        }
        Assert.fail(before + ' ' + within + ' ' + after + ' ' + Limits.getDmlStatements() + ' rows ' + Limits.getDmlRows());
    }

    @IsTest
    static void aFailedActionLosesItsOwnRows() {
        Flow.Interview.Sb_Act_Undone interview = new Flow.Interview.Sb_Act_Undone(new Map<String, Object>());
        interview.start();
        List<String> noted = new List<String>();
        for (Task t : [SELECT Description FROM Task ORDER BY Subject]) noted.add(t.Description);
        Assert.fail('noted ' + String.join(noted, '; ') + ' | seen ' + Evt_FlowAct.seen.size() + ' dml ' + Limits.getDmlStatements() + '/' + Limits.getDmlRows());
    }
}
