// What a flow that a platform event triggers counts after the publisher has called out, sent email and enqueued, and what its writes leave pending.
@IsTest
private class Tst_EventFlowLimits {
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

    static void report(List<String> lines) {
        for (Task t : [SELECT Description FROM Task WITH SYSTEM_MODE ORDER BY Subject]) lines.add(t.Description);
        Assert.fail(String.join(lines, ' | '));
    }

    @IsTest
    static void afterThePublisherHasCounted() {
        Test.setMock(HttpCalloutMock.class, new Mock());
        List<String> lines = new List<String>();
        Test.startTest();
        lines.add(callout());
        Messaging.SingleEmailMessage m = new Messaging.SingleEmailMessage();
        m.setToAddresses(new List<String>{ 'a@example.invalid' });
        m.setSubject('Sandbar');
        m.setPlainTextBody('x');
        m.setSaveAsActivity(false);
        Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{ m });
        for (Integer i = 0; i < 7; i++) insert new Account(Name = 'Sb tally');
        for (Integer i = 0; i < 11; i++) {
            List<Account> rows = [SELECT Id FROM Account WHERE Name = 'Sb tally'];
        }
        System.enqueueJob(new Evt_FlowAct.Job());
        EventBus.publish(new Sb_Flow_Event__e(Note__c = 'main tally callout'));
        Test.getEventBus().deliver();
        lines.add('test ' + Limits.getQueueableJobs() + ' ' + Limits.getEmailInvocations() + ' ' + Limits.getCallouts());
        Test.stopTest();
        report(lines);
    }

    @IsTest
    static void callsOutAfterTheDelivery() {
        Test.setMock(HttpCalloutMock.class, new Mock());
        List<String> lines = new List<String>();
        EventBus.publish(new Sb_Flow_Event__e(Note__c = 'main quiet'));
        Test.startTest();
        Test.getEventBus().deliver();
        lines.add(callout());
        Test.stopTest();
        report(lines);
    }
}
