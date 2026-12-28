// Which futures that a job calls, directly or through a trigger, Test.stopTest runs.
@IsTest
private class Tst_FutureFromJobs {
    static List<String> log = new List<String>();

    class Caller implements Queueable {
        public void execute(QueueableContext ctx) {
            log.add('caller');
            later();
        }
    }

    class Waiting implements Queueable {
        public void execute(QueueableContext ctx) {
            log.add('waiting queueable');
        }
    }

    class FinalizerCalls implements Queueable, Finalizer {
        public void execute(QueueableContext ctx) {
            log.add('queueable');
            System.attachFinalizer(this);
        }
        public void execute(FinalizerContext ctx) {
            later();
            log.add('finalizer called, future calls ' + Limits.getFutureCalls() + '/' + Limits.getLimitFutureCalls());
        }
    }

    class FinalizerCallsTwice implements Queueable, Finalizer {
        public void execute(QueueableContext ctx) {
            System.attachFinalizer(this);
        }
        public void execute(FinalizerContext ctx) {
            later();
            log.add('first');
            try {
                later();
                log.add('second');
            } catch (Exception e) {
                log.add(e.getTypeName() + ' ' + e.getMessage());
            }
        }
    }

    class BodyAndFinalizerCall implements Queueable, Finalizer {
        public void execute(QueueableContext ctx) {
            later();
            log.add('body ' + Limits.getFutureCalls() + '/' + Limits.getLimitFutureCalls());
            System.attachFinalizer(this);
        }
        public void execute(FinalizerContext ctx) {
            log.add('finalizer ' + Limits.getFutureCalls() + '/' + Limits.getLimitFutureCalls());
            try {
                later();
                log.add('called ' + Limits.getFutureCalls() + '/' + Limits.getLimitFutureCalls());
            } catch (Exception e) {
                log.add(e.getTypeName() + ' ' + e.getMessage());
            }
        }
    }

    class Throws implements Queueable {
        public void execute(QueueableContext ctx) {
            Integer x = 1 / 0;
        }
    }

    class Inserts implements Queueable {
        public void execute(QueueableContext ctx) {
            insert new Sb_Place__c();
            log.add('queueable inserted');
        }
    }

    @future
    static void later() {
        log.add('future ran');
    }

    @future
    static void enqueuesCaller() {
        log.add('first future');
        System.enqueueJob(new Caller());
    }

    @future
    static void enqueuesThrower() {
        System.enqueueJob(new Throws());
    }

    @future
    static void throwsLater() {
        Integer x = 1 / 0;
    }

    static String jobs() {
        List<String> rows = new List<String>();
        for (AsyncApexJob job : [SELECT JobType, MethodName, Status FROM AsyncApexJob ORDER BY JobType, Status, MethodName]) {
            rows.add(job.JobType + ' ' + job.MethodName + ' ' + job.Status);
        }
        return String.join(rows, ', ');
    }

    static void stop() {
        String stopped = 'stopped';
        try {
            Test.stopTest();
        } catch (Exception e) {
            stopped = e.getTypeName() + ' ' + e.getMessage();
        }
        log.addAll(Sb_PlaceFuture.log);
        for (Account seen : [SELECT Name FROM Account WHERE Name LIKE 'Sbffj %' ORDER BY Name]) {
            log.add(seen.Name);
        }
        Assert.fail(String.join(log, ', ') + ' / ' + stopped + ' / ' + jobs());
    }

    @IsTest
    static void queueableCalls() {
        Test.startTest();
        System.enqueueJob(new Caller());
        stop();
    }

    @IsTest
    static void queueableFromFutureCalls() {
        Test.startTest();
        enqueuesCaller();
        stop();
    }

    @IsTest
    static void queueableCallsBeforeSecondQueueable() {
        Test.startTest();
        System.enqueueJob(new Caller());
        System.enqueueJob(new Waiting());
        stop();
    }

    @IsTest
    static void finalizerCalls() {
        Test.startTest();
        System.enqueueJob(new FinalizerCalls());
        stop();
    }

    @IsTest
    static void finalizerCallsTwice() {
        Test.startTest();
        System.enqueueJob(new FinalizerCallsTwice());
        stop();
    }

    @IsTest
    static void bodyAndFinalizerCall() {
        Test.startTest();
        System.enqueueJob(new BodyAndFinalizerCall());
        stop();
    }

    @IsTest
    static void queueableTriggerCalls() {
        Sb_PlaceFuture.armed = true;
        Test.startTest();
        System.enqueueJob(new Inserts());
        stop();
    }

    @IsTest
    static void batchTriggerCalls() {
        Sb_PlaceFuture.armed = true;
        Test.startTest();
        Database.executeBatch(new Sb_PlaceBatch());
        stop();
    }

    @IsTest
    static void scheduledTriggerCalls() {
        Test.startTest();
        System.schedule('Sbffj', '0 0 0 1 1 ?', new Sb_PlaceSchedule());
        stop();
    }

    @IsTest
    static void futureThrowsAtMethodEnd() {
        throwsLater();
    }

    @IsTest
    static void queueableOfFutureThrowsAtMethodEnd() {
        enqueuesThrower();
    }
}
