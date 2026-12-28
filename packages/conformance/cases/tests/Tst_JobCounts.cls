// What a Queueable, a batch, a scheduled job and an event delivery count, after the test before them has sent email, called out and enqueued.
@IsTest
private class Tst_JobCounts {
    static void send() {
        Messaging.SingleEmailMessage m = new Messaging.SingleEmailMessage();
        m.setToAddresses(new List<String>{ 'a@example.invalid' });
        m.setSubject('Sandbar');
        m.setPlainTextBody('x');
        m.setSaveAsActivity(false);
        Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{ m });
    }

    static void callOut() {
        Test.setMock(HttpCalloutMock.class, new Sb_JobCallout.Ok());
        Sb_JobCounts.log.add(Sb_JobCallout.callout());
    }

    static void publish(String name) {
        EventBus.publish(new Sb_Event2__e(Note__c = 'sbcount ' + name));
    }

    static void show() {
        System.assertEquals('', String.join(Sb_JobCounts.log, ' | '));
    }

    @IsTest
    static void queueable() {
        Test.startTest();
        callOut();
        send();
        System.enqueueJob(new Sb_JobCounts.Job('job'));
        Sb_JobCounts.read('test');
        Test.stopTest();
        Sb_JobCounts.read('stopped');
        show();
    }

    @IsTest
    static void batch() {
        Test.startTest();
        send();
        System.enqueueJob(new Sb_JobCounts.Job('job'));
        Database.executeBatch(new Sb_JobCountsBatch(null));
        Test.stopTest();
        show();
    }

    @IsTest
    static void batchTransactions() {
        Test.startTest();
        Database.executeBatch(new Sb_JobCountsBatch('one'));
        Test.stopTest();
        show();
    }

    @IsTest
    static void batchThatEnqueuesTwo() {
        Test.startTest();
        Database.executeBatch(new Sb_JobCountsBatch('two'));
        try {
            Test.stopTest();
        } catch (Exception e) {
            Sb_JobCounts.log.add('stopTest ' + e.getTypeName() + ' ' + e.getMessage());
        }
        show();
    }

    @IsTest
    static void scheduled() {
        Test.startTest();
        send();
        System.enqueueJob(new Sb_JobCounts.Job('job'));
        System.schedule('Sb job counts', '0 0 0 1 1 ? 2099', new Sb_JobCountsSchedule());
        Test.stopTest();
        show();
    }

    @IsTest
    static void eventDelivery() {
        Test.startTest();
        callOut();
        send();
        System.enqueueJob(new Sb_JobCounts.Job('job'));
        publish('delivered');
        Test.getEventBus().deliver();
        Sb_JobCounts.read('test');
        publish('stopped');
        Test.stopTest();
        show();
    }

    @IsTest
    static void eventCallsOutAfterDml() {
        Test.setMock(HttpCalloutMock.class, new Sb_JobCallout.Ok());
        Test.startTest();
        insert new Account(Name = 'Sb counts');
        publish('calling');
        Test.getEventBus().deliver();
        Test.stopTest();
        show();
    }

    @IsTest
    static void callsOutAfterADelivery() {
        Test.startTest();
        publish('delivered');
        Test.getEventBus().deliver();
        callOut();
        Sb_JobCounts.read('test');
        Test.stopTest();
        show();
    }

    @IsTest
    static void callsOutAfterADeliveryThatWrites() {
        Test.startTest();
        publish('writes');
        Test.getEventBus().deliver();
        callOut();
        Sb_JobCounts.read('test');
        Test.stopTest();
        show();
    }

    @IsTest
    static void callsOutAfterADeliveryOfAnEarlierPublish() {
        publish('writes');
        Test.startTest();
        Test.getEventBus().deliver();
        callOut();
        Sb_JobCounts.read('test');
        Test.stopTest();
        show();
    }

    @IsTest
    static void callsOutAfterAQuietDeliveryOfAnEarlierPublish() {
        publish('delivered');
        Test.startTest();
        Test.getEventBus().deliver();
        callOut();
        Sb_JobCounts.read('test');
        Test.stopTest();
        show();
    }
}
