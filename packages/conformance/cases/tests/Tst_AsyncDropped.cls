// What becomes of a future method that a job calls, and how far a Queueable with a stack depth of its own goes.
@IsTest
private class Tst_AsyncDropped {
    static List<String> log = new List<String>();

    class Calls implements Queueable {
        public void execute(QueueableContext ctx) {
            boom();
            log.add('called, future calls ' + Limits.getFutureCalls() + '/' + Limits.getLimitFutureCalls());
        }
    }

    class CallsFromFinalizer implements Queueable, Finalizer {
        public void execute(QueueableContext ctx) {
            System.attachFinalizer(this);
        }
        public void execute(FinalizerContext ctx) {
            boom();
            log.add('called');
        }
    }

    class Deep implements Queueable {
        Integer n;
        Deep(Integer n) { this.n = n; }
        public void execute(QueueableContext ctx) {
            log.add('queueable ' + n);
            if (n >= 20) return;
            try {
                System.enqueueJob(new Deep(n + 1));
            } catch (Exception e) {
                log.add(e.getTypeName() + ' ' + e.getMessage());
            }
        }
    }

    @future
    static void boom() {
        Integer x = 1 / 0;
    }

    static void stop() {
        String stopped = 'stopTest returned';
        try {
            Test.stopTest();
        } catch (Exception e) {
            stopped = e.getTypeName() + ' ' + e.getMessage();
        }
        Assert.fail(String.join(log, ', ') + ' / ' + stopped);
    }

    @IsTest
    static void queueableCalls() {
        Test.startTest();
        System.enqueueJob(new Calls());
        stop();
    }

    @IsTest
    static void queueableCallsWithoutStopTest() {
        System.enqueueJob(new Calls());
    }

    @IsTest
    static void queueableQueuedBeforeStartTest() {
        System.enqueueJob(new Calls());
        Test.startTest();
        stop();
    }

    @IsTest
    static void finalizerCalls() {
        Test.startTest();
        System.enqueueJob(new CallsFromFinalizer());
        stop();
    }

    @IsTest
    static void queueableWithDepth() {
        AsyncOptions options = new AsyncOptions();
        options.MaximumQueueableStackDepth = 5;
        Test.startTest();
        System.enqueueJob(new Deep(1), options);
        stop();
    }
}
