// What a platform event trigger that throws EventBus.RetryableException does in a test. Observations are reported through Assert.fail.
@IsTest
private class Tst_SvRetrySubscriber {
    static List<String> log = new List<String>();

    static void publish(String kind) {
        EventBus.publish(new Sb_Event2__e(Note__c = 'sbre ' + kind));
    }

    static void note(String step) {
        List<String> names = new List<String>();
        for (Account a : [SELECT Name FROM Account WHERE Name LIKE 'Sbre%' ORDER BY Name]) names.add(a.Name);
        log.add(step + ': rows [' + String.join(names, ',') + '] seen [' + String.join(Sb_Retry.seen, '; ') + ']');
        Sb_Retry.seen.clear();
    }

    static void deliver(String step) {
        try {
            Test.getEventBus().deliver();
            note(step);
        } catch (Exception e) {
            note(step + ' caught ' + e.getTypeName() + ' ' + e.getMessage());
        }
    }

    static void subscriber(String name) {
        for (EventBusSubscriber s : [SELECT Name, Retries, LastError, Status FROM EventBusSubscriber WHERE Topic = 'Sb_Event2__e' AND Type = 'ApexTrigger' AND Name = :name]) {
            log.add(s.Name + ' retries=' + s.Retries + ' lastError=' + s.LastError + ' status=' + s.Status);
        }
    }

    static void report() {
        Assert.fail(String.join(log, ' | ') + ' | dml=' + Limits.getDmlStatements() + ' dmlRows=' + Limits.getDmlRows());
    }

    @IsTest
    static void retriedOnce() {
        publish('once');
        deliver('1');
        subscriber('Sb_RetryTrg');
        deliver('2');
        subscriber('Sb_RetryTrg');
        deliver('3');
        report();
    }

    @IsTest
    static void retriedTwiceWithNoMessage() {
        publish('twice');
        deliver('1');
        deliver('2');
        subscriber('Sb_RetryTrg');
        deliver('3');
        subscriber('Sb_RetryTrg');
        report();
    }

    @IsTest
    static void alwaysRetried() {
        publish('always');
        for (Integer i = 1; i <= 12; i++) deliver('' + i);
        subscriber('Sb_RetryTrg');
        subscriber('Sb_RetryPeerTrg');
        report();
    }

    @IsTest
    static void publishedAfterRetriesRanOut() {
        publish('always');
        for (Integer i = 1; i <= 12; i++) Test.getEventBus().deliver();
        note('spent');
        publish('later');
        deliver('1');
        subscriber('Sb_RetryTrg');
        report();
    }

    @IsTest
    static void retriedAtStopTest() {
        Test.startTest();
        publish('always');
        Test.stopTest();
        note('stopped');
        subscriber('Sb_RetryTrg');
        deliver('1');
        report();
    }

    @IsTest
    static void onceAtStopTest() {
        Test.startTest();
        publish('once');
        Test.stopTest();
        note('stopped');
        subscriber('Sb_RetryTrg');
        deliver('1');
        report();
    }

    @IsTest
    static void retriedAfterTheTest() {
        publish('always');
    }

    @IsTest
    static void publishedWhileARetryWaits() {
        publish('once');
        deliver('1');
        publish('later');
        deliver('2');
        deliver('3');
        subscriber('Sb_RetryTrg');
        report();
    }

    @IsTest
    static void batchWithOneThatAsks() {
        publish('ok');
        publish('once');
        publish('other');
        deliver('1');
        deliver('2');
        report();
    }

    @IsTest
    static void publishesThenAsks() {
        publish('publish');
        deliver('1');
        deliver('2');
        deliver('3');
        report();
    }

    @IsTest
    static void asksThenFails() {
        publish('thenfail');
        deliver('1');
        subscriber('Sb_RetryTrg');
        deliver('2');
        subscriber('Sb_RetryTrg');
        deliver('3');
        report();
    }

    @IsTest
    static void publishedAfterASuccessfulRetry() {
        publish('once');
        deliver('1');
        deliver('2');
        publish('later');
        deliver('3');
        subscriber('Sb_RetryTrg');
        report();
    }

    @IsTest
    static void publishedAfterAFailedRetry() {
        publish('thenfail');
        deliver('1');
        deliver('2');
        publish('later');
        deliver('3');
        subscriber('Sb_RetryTrg');
        report();
    }

    @IsTest
    static void joinsABatchThatRunsOut() {
        publish('always');
        for (Integer i = 1; i <= 5; i++) Test.getEventBus().deliver();
        note('five');
        publish('later');
        for (Integer i = 6; i <= 9; i++) Test.getEventBus().deliver();
        note('nine');
        deliver('10');
        deliver('11');
        subscriber('Sb_RetryTrg');
        report();
    }

    @IsTest
    static void asksWithASubclass() {
        publish('sub');
        deliver('1');
        subscriber('Sb_RetryTrg');
        deliver('2');
        report();
    }

    @IsTest
    static void twoSubscribersAsk() {
        publish('both');
        deliver('1');
        subscriber('Sb_RetryTrg');
        subscriber('Sb_RetryPeerTrg');
        deliver('2');
        publish('later');
        deliver('3');
        deliver('4');
        subscriber('Sb_RetryTrg');
        subscriber('Sb_RetryPeerTrg');
        report();
    }

    @IsTest
    static void queuedByARunThatAsks() {
        Test.startTest();
        publish('job');
        deliver('1');
        deliver('2');
        Test.stopTest();
        note('stopped');
        log.add('jobs ' + [SELECT COUNT() FROM AsyncApexJob WHERE JobType = 'Queueable' AND ApexClass.Name = 'Sb_Retry']);
        report();
    }

    @IsTest
    static void alwaysAskingAfterASuccessfulRetry() {
        publish('once');
        deliver('1');
        deliver('2');
        publish('always');
        for (Integer i = 3; i <= 13; i++) deliver('' + i);
        subscriber('Sb_RetryTrg');
        report();
    }

    @IsTest
    static void asksWithANullMessage() {
        publish('nulled');
        deliver('1');
        subscriber('Sb_RetryTrg');
        deliver('2');
        report();
    }

    @IsTest
    static void futureOfARunThatAsks() {
        Test.startTest();
        publish('future');
        deliver('1');
        deliver('2');
        Test.stopTest();
        note('stopped');
        report();
    }

    @IsTest
    static void thrownByTheTest() {
        throw new EventBus.RetryableException('from a test');
    }

    @IsTest
    static void thrownByAnAccountTrigger() {
        try {
            insert new Account(Name = 'Sbre trigger');
        } catch (Exception e) {
            log.add(e.getTypeName() + ' ' + e.getMessage());
        }
        Database.SaveResult r = Database.insert(new Account(Name = 'Sbre trigger'), false);
        log.add(r.isSuccess() + ' ' + r.getErrors()[0].getStatusCode() + ' ' + r.getErrors()[0].getMessage());
        report();
    }
}
