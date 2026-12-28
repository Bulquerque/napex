public class Sb_JobCountsBatch implements Database.Batchable<Integer> {
    private String enqueues;

    public Sb_JobCountsBatch(String enqueues) {
        this.enqueues = enqueues;
    }

    public Iterable<Integer> start(Database.BatchableContext ctx) {
        Sb_JobCounts.read('start');
        if (enqueues == 'one') {
            send();
            System.enqueueJob(new Quiet());
            Sb_JobCounts.read('start after');
        }
        if (enqueues == 'two') {
            System.enqueueJob(new Quiet());
            try {
                System.enqueueJob(new Quiet());
                Sb_JobCounts.log.add('second enqueued');
            } catch (Exception e) {
                Sb_JobCounts.log.add(e.getTypeName() + ' ' + e.getMessage());
            }
        }
        return new List<Integer>{ 1 };
    }

    public void execute(Database.BatchableContext ctx, List<Integer> scope) {
        Sb_JobCounts.read('execute');
        if (enqueues == 'one') {
            System.enqueueJob(new Quiet());
            Sb_JobCounts.read('execute after');
        }
    }

    public void finish(Database.BatchableContext ctx) {
        Sb_JobCounts.read('finish');
    }

    private static void send() {
        Messaging.SingleEmailMessage m = new Messaging.SingleEmailMessage();
        m.setToAddresses(new List<String>{ 'a@example.invalid' });
        m.setSubject('Sandbar');
        m.setPlainTextBody('x');
        m.setSaveAsActivity(false);
        Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{ m });
    }

    public class Quiet implements Queueable {
        public void execute(QueueableContext qc) {
        }
    }
}
