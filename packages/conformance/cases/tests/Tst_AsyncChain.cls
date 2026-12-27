// How far Test.stopTest follows jobs that enqueue jobs: the chain ends itself after 60 links.
@IsTest
private class Tst_AsyncChain {
    static final Integer MAX = 60;
    static List<String> log = new List<String>();

    static void note(String link) {
        insert new Account(Name = 'Sbac ' + link + ' sees ' + log.size());
        log.add(link);
    }

    class Alternating implements Queueable {
        Integer n;
        Alternating(Integer n) { this.n = n; }
        public void execute(QueueableContext ctx) {
            note('queueable ' + n);
            if (n >= MAX) return;
            try {
                later(n + 1);
            } catch (Exception e) {
                note(e.getTypeName() + ' ' + e.getMessage());
            }
        }
    }

    @future
    static void later(Integer n) {
        note('future ' + n);
        if (n >= MAX) return;
        try {
            System.enqueueJob(new Alternating(n + 1));
        } catch (Exception e) {
            note(e.getTypeName() + ' ' + e.getMessage());
        }
    }

    class Again implements Queueable {
        Integer n;
        Integer depth;
        Again(Integer n, Integer depth) { this.n = n; this.depth = depth; }
        public void execute(QueueableContext ctx) {
            note('queueable ' + n);
            if (n >= MAX) return;
            try {
                if (depth == null) {
                    System.enqueueJob(new Again(n + 1, depth));
                } else {
                    System.enqueueJob(new Again(n + 1, depth), options(depth));
                }
            } catch (Exception e) {
                note(e.getTypeName() + ' ' + e.getMessage());
            }
        }
    }

    class Finalized implements Queueable, Finalizer {
        Integer n;
        Boolean bridge;
        Finalized(Integer n, Boolean bridge) { this.n = n; this.bridge = bridge; }
        public void execute(QueueableContext ctx) {
            System.attachFinalizer(this);
            note('queueable ' + n);
        }
        public void execute(FinalizerContext ctx) {
            note('finalizer ' + n);
            if (n >= MAX) return;
            try {
                if (bridge) {
                    finalizedLater(n + 1);
                } else {
                    System.enqueueJob(new Finalized(n + 1, false));
                }
            } catch (Exception e) {
                note(e.getTypeName() + ' ' + e.getMessage());
            }
        }
    }

    @future
    static void finalizedLater(Integer n) {
        note('future ' + n);
        if (n >= MAX) return;
        try {
            System.enqueueJob(new Finalized(n + 1, true));
        } catch (Exception e) {
            note(e.getTypeName() + ' ' + e.getMessage());
        }
    }

    static AsyncOptions options(Integer depth) {
        AsyncOptions options = new AsyncOptions();
        options.MaximumQueueableStackDepth = depth;
        return options;
    }

    static void report(String stopped) {
        List<String> rows = new List<String>();
        for (Account a : [SELECT Name FROM Account WHERE Name LIKE 'Sbac %' ORDER BY Id]) rows.add(a.Name.removeStart('Sbac '));
        Integer total = rows.size();
        if (total > 12) {
            List<String> ends = new List<String>();
            for (Integer i = 0; i < total; i++) if (i < 6 || i >= total - 6) ends.add(rows[i]);
            rows = ends;
        }
        List<String> jobs = new List<String>();
        for (AggregateResult r : [SELECT JobType t, Status s, COUNT(Id) c FROM AsyncApexJob GROUP BY JobType, Status ORDER BY JobType, Status]) {
            jobs.add(r.get('t') + ' ' + r.get('s') + ' ' + r.get('c'));
        }
        Assert.fail(total + ' links: ' + String.join(rows, ', ') + ' / statics ' + log.size() + ' / jobs ' + String.join(jobs, ', ') + ' / ' + stopped);
    }

    static void stop() {
        String stopped = 'stopTest returned';
        try {
            Test.stopTest();
        } catch (Exception e) {
            stopped = e.getTypeName() + ' ' + e.getMessage();
        }
        report(stopped);
    }

    @IsTest
    static void queueableFirst() {
        log.add('test');
        Test.startTest();
        System.enqueueJob(new Alternating(1));
        stop();
    }

    @IsTest
    static void futureFirst() {
        log.add('test');
        Test.startTest();
        later(1);
        stop();
    }

    @IsTest
    static void twoFutures() {
        Test.startTest();
        later(1);
        later(1);
        stop();
    }

    @IsTest
    static void queueableAlone() {
        Test.startTest();
        System.enqueueJob(new Again(1, null));
        stop();
    }

    @IsTest
    static void queueableAloneWithDepth() {
        Test.startTest();
        System.enqueueJob(new Again(1, 5), options(5));
        stop();
    }

    @IsTest
    static void finalizerEnqueues() {
        Test.startTest();
        System.enqueueJob(new Finalized(1, false));
        stop();
    }

    @IsTest
    static void finalizerBridges() {
        Test.startTest();
        System.enqueueJob(new Finalized(1, true));
        stop();
    }
}
