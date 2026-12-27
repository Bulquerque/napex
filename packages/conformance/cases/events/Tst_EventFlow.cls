// The flows a platform event triggers: when they run, as whom, in which batches, beside an Apex trigger, and what a fault leaves.
// Observations are reported through Assert.fail so the recording carries them in the method's message. `kept` is what survives in the test's own statics, `noted` what the flows wrote to the org.
@IsTest
private class Tst_EventFlow {
    static List<String> kept = new List<String>();

    class Mock implements HttpCalloutMock {
        public HttpResponse respond(HttpRequest request) {
            HttpResponse response = new HttpResponse();
            response.setBody('mocked');
            return response;
        }
    }

    static void one(List<String> notes) {
        List<Sb_Flow_Event__e> events = new List<Sb_Flow_Event__e>();
        for (String note : notes) events.add(new Sb_Flow_Event__e(Note__c = note));
        EventBus.publish(events);
    }

    static void deliver(String step) {
        kept.add(step);
        Test.getEventBus().deliver();
        Evt_FlowAct.note('-- ' + step);
    }

    /** For what the org orders differently from one org to the next: the subscribers of an event, and one event type beside another. */
    static void reportInAnyOrder() {
        List<String> noted = new List<String>();
        for (Task t : [SELECT Description FROM Task WITH SYSTEM_MODE]) noted.add(t.Description);
        noted.sort();
        List<String> rows = new List<String>();
        for (Sb_Flow__c r : [SELECT Mode__c, Note__c FROM Sb_Flow__c WITH SYSTEM_MODE ORDER BY Mode__c, Note__c]) rows.add(r.Mode__c + ' ' + r.Note__c);
        Assert.fail('noted ' + String.join(noted, '; ') + ' | rows ' + rows);
    }

    static void report() {
        List<String> noted = new List<String>();
        for (Task t : [SELECT Description, CreatedBy.Name FROM Task WITH SYSTEM_MODE ORDER BY Subject]) noted.add(t.Description + (t.Description.contains('context') ? ' creator=' + t.CreatedBy.Name : ''));
        List<String> rows = new List<String>();
        for (Sb_Flow__c r : [SELECT Mode__c, Note__c, CreatedBy.Name, Owner.Name FROM Sb_Flow__c WITH SYSTEM_MODE ORDER BY Note__c]) rows.add(r.Mode__c + ' ' + r.Note__c + (r.Note__c.contains('context') ? ' creator=' + r.CreatedBy.Name : ''));
        Assert.fail('noted ' + String.join(noted, '; ') + ' | rows ' + (rows.size() > 10 ? '' + rows.size() : String.join(rows, '; ')) + ' | kept ' + kept + ' seen ' + Evt_FlowAct.seen.size() + ' mark ' + Evt_FlowAct.mark);
    }

    static User other() {
        Profile p = [SELECT Id FROM Profile WHERE Name = 'System Administrator' LIMIT 1];
        User u = new User(Alias = 'evtflow', Email = 'evtflow@example.com', EmailEncodingKey = 'UTF-8', LastName = 'EvtFlow', LanguageLocaleKey = 'en_US', LocaleSidKey = 'en_US', ProfileId = p.Id, TimeZoneSidKey = 'America/Los_Angeles', Username = 'evtflow' + System.currentTimeMillis() + '@example.com');
        insert u;
        return u;
    }

    @IsTest
    static void runsAtDeliver() {
        Evt_FlowAct.mark = 'by test';
        one(new List<String>{ 'main context' });
        deliver('first');
        deliver('second');
        report();
    }

    @IsTest
    static void runsAtStopTest() {
        Evt_FlowAct.mark = 'by test';
        one(new List<String>{ 'main before' });
        Test.startTest();
        one(new List<String>{ 'main within' });
        kept.add('started');
        Test.stopTest();
        report();
    }

    @IsTest
    static void runsAtNeither() {
        one(new List<String>{ 'main' });
        kept.add('published');
        report();
    }

    @IsTest
    static void staticsAfterADeliveryOfNothing() {
        Evt_FlowAct.mark = 'by test';
        kept.add('published');
        deliver('first');
        report();
    }

    @IsTest
    static void staticsAfterAFlowWithNothingToDo() {
        Evt_FlowAct.mark = 'by test';
        one(new List<String>{ 'none' });
        deliver('first');
        report();
    }

    @IsTest
    static void staticsOfTheFlow() {
        one(new List<String>{ 'main mark' });
        deliver('first');
        one(new List<String>{ 'main context' });
        deliver('second');
        report();
    }

    @IsTest
    static void onlyTheEventsItsDecisionTakes() {
        one(new List<String>{ 'main a', 'none', 'main b' });
        deliver('first');
        report();
    }

    @IsTest
    static void severalPublishesAreOneBatch() {
        one(new List<String>{ 'main a', 'main b' });
        one(new List<String>{ 'main c' });
        deliver('first');
        report();
    }

    @IsTest
    static void aLargeBatch() {
        List<String> notes = new List<String>();
        for (Integer i = 0; i < 450; i++) notes.add('main ' + i);
        one(notes);
        deliver('first');
        report();
    }

    @IsTest
    static void publishedByAnother() {
        System.runAs(other()) {
            one(new List<String>{ 'main context' });
        }
        deliver('first');
        report();
    }

    @IsTest
    static void publishedByTwo() {
        one(new List<String>{ 'main context a' });
        System.runAs(other()) {
            one(new List<String>{ 'main context b' });
        }
        one(new List<String>{ 'main context c' });
        deliver('first');
        report();
    }

    @IsTest
    static void deliveredWithinRunAs() {
        one(new List<String>{ 'main context' });
        System.runAs(other()) {
            Test.getEventBus().deliver();
        }
        report();
    }

    @IsTest
    static void limitsAreItsOwn() {
        insert new Sb_Flow__c(Mode__c = 'evf', Note__c = 'mine');
        one(new List<String>{ 'main context a', 'main context b' });
        Integer before = Limits.getDmlStatements();
        Test.getEventBus().deliver();
        Evt_FlowAct.note('test counts ' + (Limits.getDmlStatements() - before) + ' more, queries ' + Limits.getQueries());
        report();
    }

    @IsTest
    static void actionsInTransactionsOfTheirOwn() {
        Evt_FlowAct.mark = 'by test';
        one(new List<String>{ 'split context' });
        deliver('first');
        report();
    }

    @IsTest
    static void theEventAsInput() {
        one(new List<String>{ 'list a', 'list b' });
        deliver('first');
        report();
    }

    @IsTest
    static void unhandledApexFault() {
        Evt_FlowAct.mark = 'by test';
        insert new Sb_Flow__c(Mode__c = 'evf', Note__c = 'mine');
        one(new List<String>{ 'main throw' });
        deliver('first');
        deliver('second');
        report();
    }

    @IsTest
    static void unhandledApexFaultAtStopTest() {
        Test.startTest();
        one(new List<String>{ 'main throw' });
        Test.stopTest();
        report();
    }

    @IsTest
    static void unhandledApexFaultBesideOtherEvents() {
        one(new List<String>{ 'main a', 'main throw', 'main b' });
        deliver('first');
        deliver('second');
        report();
    }

    @IsTest
    static void unhandledSaveFault() {
        Evt_FlowAct.mark = 'by test';
        one(new List<String>{ 'main save' });
        deliver('first');
        deliver('second');
        report();
    }

    @IsTest
    static void unhandledSaveFaultBesideOtherEvents() {
        one(new List<String>{ 'main a', 'main save', 'main b' });
        deliver('first');
        report();
    }

    @IsTest
    static void handledApexFault() {
        one(new List<String>{ 'handled a', 'handled throw' });
        deliver('first');
        report();
    }

    @IsTest
    static void handledSaveFault() {
        one(new List<String>{ 'handled a', 'handled hsave' });
        deliver('first');
        report();
    }

    @IsTest
    static void unhandledRetryableException() {
        one(new List<String>{ 'main retry' });
        deliver('first');
        deliver('second');
        report();
    }

    @IsTest
    static void handledRetryableException() {
        one(new List<String>{ 'handled retry' });
        deliver('first');
        deliver('second');
        report();
    }

    @IsTest
    static void eventsItPublishes() {
        one(new List<String>{ 'main publish' });
        deliver('first');
        deliver('second');
        report();
    }

    @IsTest
    static void eventsItPublishesBeforeAFault() {
        one(new List<String>{ 'main publish', 'main throw' });
        deliver('first');
        deliver('second');
        report();
    }

    @IsTest
    static void jobsItQueuesAtStopTest() {
        Test.startTest();
        one(new List<String>{ 'main job' });
        Test.stopTest();
        report();
    }

    @IsTest
    static void jobsItQueuesAtDeliver() {
        Test.startTest();
        one(new List<String>{ 'main job' });
        deliver('first');
        Test.stopTest();
        report();
    }

    @IsTest
    static void besideATrigger() {
        EventBus.publish(new Sb_Flow_Event2__e(Note__c = 'context'));
        deliver('first');
        reportInAnyOrder();
    }

    @IsTest
    static void besideATriggerPublishedByAnother() {
        System.runAs(other()) {
            EventBus.publish(new Sb_Flow_Event2__e(Note__c = 'context'));
        }
        deliver('first');
        reportInAnyOrder();
    }

    @IsTest
    static void besideATriggerThatThrows() {
        EventBus.publish(new Sb_Flow_Event2__e(Note__c = 'ttt'));
        deliver('first');
        deliver('second');
        reportInAnyOrder();
    }

    @IsTest
    static void aFaultBesideATrigger() {
        EventBus.publish(new Sb_Flow_Event2__e(Note__c = 'throw'));
        deliver('first');
        deliver('second');
        reportInAnyOrder();
    }

    @IsTest
    static void twoEventTypes() {
        EventBus.publish(new Sb_Flow_Event2__e(Note__c = 'two'));
        one(new List<String>{ 'main' });
        deliver('first');
        reportInAnyOrder();
    }

    @IsTest
    static void limitsAtStopTest() {
        insert new Sb_Flow__c(Mode__c = 'evf', Note__c = 'mine');
        Test.startTest();
        one(new List<String>{ 'main context' });
        Test.stopTest();
        Evt_FlowAct.note('after ' + Evt_FlowAct.context());
        report();
    }

    @IsTest
    static void actionInATransactionOfItsOwnAtStopTest() {
        Test.startTest();
        one(new List<String>{ 'split context' });
        Test.stopTest();
        deliver('first');
        report();
    }

    @IsTest
    static void actionInATransactionOfItsOwnDeliveredBeforeStopTest() {
        Test.startTest();
        one(new List<String>{ 'split' });
        deliver('first');
        deliver('second');
        Test.stopTest();
        report();
    }

    @IsTest
    static void publishedByAnotherFirst() {
        System.runAs(other()) {
            one(new List<String>{ 'main a' });
        }
        one(new List<String>{ 'main b' });
        deliver('first');
        report();
    }

    @IsTest
    static void aRerunPublishesAgain() {
        one(new List<String>{ 'main publish', 'main save' });
        deliver('first');
        deliver('second');
        report();
    }

    @IsTest
    static void jobsQueuedBeforeAFault() {
        Test.startTest();
        one(new List<String>{ 'main job', 'main throw' });
        deliver('first');
        Test.stopTest();
        report();
    }

    @IsTest
    static void jobsQueuedBeforeARerun() {
        Test.startTest();
        one(new List<String>{ 'main job', 'main save' });
        deliver('first');
        Test.stopTest();
        report();
    }

    @IsTest
    static void aMockedCallout() {
        Test.setMock(HttpCalloutMock.class, new Mock());
        Test.startTest();
        one(new List<String>{ 'main callout' });
        Test.stopTest();
        report();
    }

    @IsTest
    static void aMockedCalloutAtDeliver() {
        Test.setMock(HttpCalloutMock.class, new Mock());
        one(new List<String>{ 'main callout' });
        deliver('first');
        report();
    }

    @IsTest
    static void aCalloutWithoutAMock() {
        Test.startTest();
        one(new List<String>{ 'main callout' });
        Test.stopTest();
        report();
    }

    @IsTest
    static void publishedByATrigger() {
        EventBus.publish(new Sb_Flow_Event2__e(Note__c = 'chain'));
        deliver('first');
        deliver('second');
        reportInAnyOrder();
    }

    @IsTest
    static void unhandledApexFaultBesideAnotherPath() {
        one(new List<String>{ 'handled a', 'none', 'main throw' });
        deliver('first');
        deliver('second');
        report();
    }

    @IsTest
    static void unhandledApexFaultOfOneUser() {
        one(new List<String>{ 'main a' });
        System.runAs(other()) {
            one(new List<String>{ 'main throw' });
        }
        deliver('first');
        deliver('second');
        report();
    }

    @IsTest
    static void unhandledApexFaultOfTheFirstUser() {
        System.runAs(other()) {
            one(new List<String>{ 'main throw' });
        }
        one(new List<String>{ 'main a' });
        deliver('first');
        deliver('second');
        report();
    }

    @IsTest
    static void unhandledSaveFaultOfOneUser() {
        one(new List<String>{ 'main a' });
        System.runAs(other()) {
            one(new List<String>{ 'main save' });
        }
        deliver('first');
        deliver('second');
        report();
    }

    @IsTest
    static void twoFlows() {
        EventBus.publish(new List<Sb_Flow_Event2__e>{ new Sb_Flow_Event2__e(Note__c = 'also a'), new Sb_Flow_Event2__e(Note__c = 'also b') });
        deliver('first');
        deliver('second');
        reportInAnyOrder();
    }

    @IsTest
    static void twoFlowsOfWhichOneFails() {
        EventBus.publish(new List<Sb_Flow_Event2__e>{ new Sb_Flow_Event2__e(Note__c = 'also a'), new Sb_Flow_Event2__e(Note__c = 'also throw') });
        deliver('first');
        deliver('second');
        reportInAnyOrder();
    }

    @IsTest
    static void twoFlowsOfWhichTheOtherFails() {
        EventBus.publish(new List<Sb_Flow_Event2__e>{ new Sb_Flow_Event2__e(Note__c = 'also a'), new Sb_Flow_Event2__e(Note__c = 'also abad') });
        deliver('first');
        deliver('second');
        reportInAnyOrder();
    }
}
