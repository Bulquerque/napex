// What a future method counts afresh when the test before it has enqueued Queueables, sent email and called futures.
@IsTest
private class Tst_FutureLimits {
    static List<String> log = new List<String>();

    static String counts() {
        return 'queueable ' + Limits.getQueueableJobs() + '/' + Limits.getLimitQueueableJobs()
            + ' email ' + Limits.getEmailInvocations() + '/' + Limits.getLimitEmailInvocations()
            + ' future ' + Limits.getFutureCalls() + '/' + Limits.getLimitFutureCalls()
            + ' async ' + Limits.getAsyncCalls() + '/' + Limits.getLimitAsyncCalls();
    }

    static void send() {
        Messaging.SingleEmailMessage m = new Messaging.SingleEmailMessage();
        m.setToAddresses(new List<String>{ 'a@example.invalid' });
        m.setSubject('Sandbar');
        m.setPlainTextBody('x');
        m.setSaveAsActivity(false);
        Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{ m });
    }

    static void show() {
        System.assertEquals('', String.join(log, ' | '));
    }

    public class Job implements Queueable {
        private String name;
        public Job(String name) {
            this.name = name;
        }
        public void execute(QueueableContext qc) {
            log.add(name + ' ' + counts());
        }
    }

    @future
    static void reads(String name) {
        log.add(name + ' ' + counts() + ' callouts ' + Limits.getCallouts() + '/' + Limits.getLimitCallouts());
    }

    public class Named implements Queueable {
        private String name;
        public Named(String name) {
            this.name = name;
        }
        public void execute(QueueableContext qc) {
            log.add(name);
        }
    }

    @future
    static void named(String name) {
        log.add(name);
    }

    @future
    static void enqueues(String name) {
        log.add(name + ' before ' + counts());
        System.enqueueJob(new Job(name + ' job'));
        log.add(name + ' after ' + counts());
    }

    @future
    static void enqueuesTwo() {
        System.enqueueJob(new Job('first'));
        try {
            System.enqueueJob(new Job('second'));
            log.add('second enqueued');
        } catch (Exception e) {
            log.add(e.getTypeName() + ' ' + e.getMessage());
        }
        log.add('after ' + counts());
    }

    @future
    static void sends(String name) {
        log.add(name + ' before ' + counts());
        send();
        log.add(name + ' after ' + counts());
    }

    @IsTest
    static void readsAfterAnEnqueue() {
        Test.startTest();
        System.enqueueJob(new Job('job'));
        reads('future');
        Test.stopTest();
        log.add('test ' + counts());
        show();
    }

    @IsTest
    static void enqueuesAfterAnEnqueue() {
        Test.startTest();
        System.enqueueJob(new Job('job'));
        enqueues('future');
        Test.stopTest();
        log.add('test ' + counts());
        show();
    }

    @IsTest
    static void enqueuesWithoutStartTest() {
        System.enqueueJob(new Job('job'));
        enqueues('future');
        Test.startTest();
        log.add('started ' + counts());
        Test.stopTest();
        log.add('test ' + counts());
        show();
    }

    @IsTest
    static void twoFuturesEnqueueOneEach() {
        Test.startTest();
        enqueues('one');
        enqueues('two');
        Test.stopTest();
        show();
    }

    @IsTest
    static void enqueuesTwoInOneFuture() {
        Test.startTest();
        enqueuesTwo();
        try {
            Test.stopTest();
        } catch (Exception e) {
            log.add('stopTest ' + e.getTypeName() + ' ' + e.getMessage());
        }
        show();
    }

    @IsTest
    static void sendsAfterASend() {
        send();
        Test.startTest();
        send();
        send();
        sends('one');
        sends('two');
        log.add('called ' + counts());
        Test.stopTest();
        log.add('test ' + counts());
        show();
    }

    @IsTest
    static void futuresAndQueueablesInTurn() {
        Test.startTest();
        System.enqueueJob(new Named('queueable one'));
        named('future one');
        System.enqueueJob(new Named('queueable two'));
        named('future two');
        Test.stopTest();
        show();
    }
}
