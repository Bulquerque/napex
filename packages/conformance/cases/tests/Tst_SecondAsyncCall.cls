// What a second async call does in a finalizer and in a batch transaction, which read a limit of 1.
@IsTest
private class Tst_SecondAsyncCall {
    static void finalizer(List<String> calls) {
        Test.startTest();
        System.enqueueJob(new Sb_Second.Job(calls));
        stopAndShow();
    }

    static void batch(Sb_SecondBatch job) {
        Test.startTest();
        Database.executeBatch(job);
        stopAndShow();
    }

    static void stopAndShow() {
        try {
            Test.stopTest();
        } catch (Exception e) {
            Sb_Carry.log.add('stopTest ' + e.getTypeName() + ' ' + e.getMessage());
        }
        System.assertEquals('', String.join(Sb_Carry.log, ' | '));
    }

    @IsTest
    static void finalizerQueueableThenFuture() {
        finalizer(new List<String>{ 'queueable', 'future' });
    }

    @IsTest
    static void finalizerFutureThenQueueable() {
        finalizer(new List<String>{ 'future', 'queueable' });
    }

    @IsTest
    static void finalizerQueueableThenBatch() {
        finalizer(new List<String>{ 'queueable', 'batch' });
    }

    @IsTest
    static void finalizerBatchThenQueueable() {
        finalizer(new List<String>{ 'batch', 'queueable' });
    }

    @IsTest
    static void finalizerQueueableThenSchedule() {
        finalizer(new List<String>{ 'queueable', 'schedule' });
    }

    @IsTest
    static void finalizerScheduleThenQueueable() {
        finalizer(new List<String>{ 'schedule', 'queueable' });
    }

    @IsTest
    static void finishQueueableThenBatch() {
        batch(new Sb_SecondBatch(new List<String>{ 'queueable', 'batch' }));
    }

    @IsTest
    static void finishBatchThenQueueable() {
        batch(new Sb_SecondBatch(new List<String>{ 'batch', 'queueable' }));
    }

    @IsTest
    static void finishBatchThenBatch() {
        batch(new Sb_SecondBatch(new List<String>{ 'batch', 'batch' }));
    }

    @IsTest
    static void finishQueueableThenSchedule() {
        batch(new Sb_SecondBatch(new List<String>{ 'queueable', 'schedule' }));
    }

    @IsTest
    static void finishScheduleThenQueueable() {
        batch(new Sb_SecondBatch(new List<String>{ 'schedule', 'queueable' }));
    }

    @IsTest
    static void finishBatchThenSchedule() {
        batch(new Sb_SecondBatch(new List<String>{ 'batch', 'schedule' }));
    }

    @IsTest
    static void finishScheduleThenBatch() {
        batch(new Sb_SecondBatch(new List<String>{ 'schedule', 'batch' }));
    }

    @IsTest
    static void finishScheduleThenSchedule() {
        batch(new Sb_SecondBatch(new List<String>{ 'schedule', 'schedule' }));
    }

    @IsTest
    static void executeQueueableThenSchedule() {
        batch(new Sb_SecondBatch(new List<String>{ 'queueable', 'schedule' }, new List<String>()));
    }
}
