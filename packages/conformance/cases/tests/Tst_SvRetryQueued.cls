// What becomes of the callbacks and jobs queued by a platform event trigger run that throws EventBus.RetryableException, and in how events of two types are numbered.
@IsTest
private class Tst_SvRetryQueued {
    static List<String> log = new List<String>();

    static void publish(String kind) {
        EventBus.publish(new Sb_Event2__e(Note__c = 'sbre ' + kind));
    }

    static void other(String kind) {
        EventBus.publish(new Sb_Event__e(Note__c = 'sbre ' + kind));
    }

    static void note(String step) {
        List<String> names = new List<String>();
        for (Account a : [SELECT Name FROM Account WHERE Name LIKE 'Sbre%' ORDER BY Name]) names.add(a.Name.replaceAll('Sbre [0-9]+', 'Sbre'));
        List<String> jobs = new List<String>();
        for (AsyncApexJob j : [SELECT JobType, Status FROM AsyncApexJob ORDER BY JobType]) jobs.add(j.JobType + ' ' + j.Status);
        List<String> seen = new List<String>();
        for (String line : Sb_Retry.seen) {
            if (!line.startsWith('peer ')) seen.add(line);
        }
        seen.sort();
        log.add(step + ': rows [' + String.join(names, ',') + '] jobs ' + jobs + ' cron ' + [SELECT COUNT() FROM CronTrigger] + ' seen [' + String.join(seen, '; ') + ']');
        Sb_Retry.seen.clear();
    }

    static void deliver(String step) {
        Test.getEventBus().deliver();
        note(step);
    }

    static void report() {
        Assert.fail(String.join(log, ' | '));
    }

    static void queuedBy(String kind) {
        Test.startTest();
        publish(kind);
        deliver('1');
        deliver('2');
        Test.stopTest();
        note('stopped');
        report();
    }

    @IsTest
    static void callback() {
        publish('callback');
        deliver('1');
        deliver('2');
        deliver('3');
        report();
    }

    @IsTest
    static void batch() {
        queuedBy('batch');
    }

    @IsTest
    static void scheduled() {
        queuedBy('sched');
    }

    @IsTest
    static void delayedBatch() {
        queuedBy('delayed');
    }

    @IsTest
    static void replayIdsOfTwoTypes() {
        other('first');
        publish('second');
        deliver('1');
        other('third');
        publish('fourth');
        deliver('2');
        report();
    }
}
