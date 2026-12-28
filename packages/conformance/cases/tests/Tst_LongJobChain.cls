// How far a test follows jobs that enqueue jobs: chains of 200, by finalizers and by MaximumQueueableStackDepth.
@IsTest
private class Tst_LongJobChain {
    static final Integer LINKS = 200;
    static List<String> log = new List<String>();

    class Deep implements Queueable {
        Integer n;
        Integer last;
        Boolean failsAtEnd;
        Deep(Integer n, Integer last, Boolean failsAtEnd) { this.n = n; this.last = last; this.failsAtEnd = failsAtEnd; }
        public void execute(QueueableContext ctx) {
            log.add(n + ' depth ' + AsyncInfo.getCurrentQueueableStackDepth() + ' of ' + (AsyncInfo.hasMaxStackDepth() ? String.valueOf(AsyncInfo.getMaximumQueueableStackDepth()) : 'none'));
            if (n >= last) {
                if (failsAtEnd) throw new IllegalArgumentException('link ' + n + ' ran');
                return;
            }
            try {
                System.enqueueJob(new Deep(n + 1, last, failsAtEnd));
            } catch (Exception e) {
                log.add(n + ' ' + e.getTypeName() + ' ' + e.getMessage());
            }
        }
    }

    class Finalized implements Queueable, Finalizer {
        Integer n;
        Integer depth;
        Boolean failsAtEnd;
        Finalized(Integer n, Integer depth, Boolean failsAtEnd) { this.n = n; this.depth = depth; this.failsAtEnd = failsAtEnd; }
        public void execute(QueueableContext ctx) {
            System.attachFinalizer(this);
            log.add(n + ' depth ' + AsyncInfo.getCurrentQueueableStackDepth() + ' of ' + (AsyncInfo.hasMaxStackDepth() ? String.valueOf(AsyncInfo.getMaximumQueueableStackDepth()) : 'none'));
            if (failsAtEnd && n >= LINKS) throw new IllegalArgumentException('link ' + n + ' ran');
        }
        public void execute(FinalizerContext ctx) {
            if (n >= LINKS) return;
            try {
                enqueue(new Finalized(n + 1, depth, failsAtEnd), depth);
            } catch (Exception e) {
                log.add(n + ' ' + e.getTypeName() + ' ' + e.getMessage());
            }
        }
    }

    static void enqueue(Queueable job, Integer depth) {
        if (depth == null) {
            System.enqueueJob(job);
            return;
        }
        AsyncOptions options = new AsyncOptions();
        options.MaximumQueueableStackDepth = depth;
        System.enqueueJob(job, options);
    }

    static void stop() {
        String stopped = 'stopTest returned';
        try {
            Test.stopTest();
        } catch (Exception e) {
            stopped = e.getTypeName() + ' ' + e.getMessage();
        }
        List<String> ends = new List<String>();
        for (Integer i = 0; i < log.size(); i++) if (i < 3 || i >= log.size() - 3) ends.add(log[i]);
        List<String> jobs = new List<String>();
        for (AggregateResult r : [SELECT Status s, COUNT(Id) c FROM AsyncApexJob WHERE JobType = 'Queueable' GROUP BY Status ORDER BY Status]) {
            jobs.add(r.get('s') + ' ' + r.get('c'));
        }
        Assert.fail(log.size() + ' lines: ' + String.join(ends, ', ') + ' / jobs ' + String.join(jobs, ', ') + ' / ' + stopped);
    }

    @IsTest
    static void finalizers() {
        Test.startTest();
        enqueue(new Finalized(1, null, false), null);
        stop();
    }

    @IsTest
    static void finalizersWithDepth() {
        Test.startTest();
        enqueue(new Finalized(1, 5, false), 5);
        stop();
    }

    @IsTest
    static void queueablesWithinDepth() {
        Test.startTest();
        enqueue(new Deep(1, LINKS, false), LINKS);
        stop();
    }

    @IsTest
    static void queueablesBeyondDepth() {
        Test.startTest();
        enqueue(new Deep(1, LINKS, false), 150);
        stop();
    }

    @IsTest
    static void queueablesWithoutDepth() {
        Test.startTest();
        enqueue(new Deep(1, LINKS, false), null);
        stop();
    }

    @IsTest
    static void finalizersAtMethodEnd() {
        enqueue(new Finalized(1, null, true), null);
    }

    @IsTest
    static void queueablesAtMethodEnd() {
        enqueue(new Deep(1, LINKS, true), LINKS);
    }
}
