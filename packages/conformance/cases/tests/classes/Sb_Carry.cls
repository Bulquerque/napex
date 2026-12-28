public class Sb_Carry {
    public static List<String> log = new List<String>();

    public static void read(String name) {
        log.add(name + ' queueable ' + Limits.getQueueableJobs() + '/' + Limits.getLimitQueueableJobs()
            + ' email ' + Limits.getEmailInvocations()
            + ' callouts ' + Limits.getCallouts() + '/' + Limits.getLimitCallouts()
            + ' dml ' + Limits.getDmlStatements() + '/' + Limits.getDmlRows()
            + ' queries ' + Limits.getQueries() + '/' + Limits.getQueryRows()
            + ' sosl ' + Limits.getSoslQueries()
            + ' async ' + Limits.getAsyncCalls() + '/' + Limits.getLimitAsyncCalls()
            + ' future ' + Limits.getFutureCalls() + '/' + Limits.getLimitFutureCalls()
            + ' immediate ' + Limits.getPublishImmediateDML()
            + ' cursors ' + Limits.getApexCursors());
    }

    public static void write() {
        insert new Account(Name = 'Sb carry');
    }

    public static void query() {
        List<Account> rows = [SELECT Id FROM Account WHERE Name = 'Sb carry'];
    }

    public static void callout(String name) {
        log.add(name + ' ' + Sb_JobCallout.callout());
    }

    public static void enqueue(String name) {
        try {
            System.enqueueJob(new Quiet());
            log.add(name + ' enqueued');
        } catch (Exception e) {
            log.add(name + ' ' + e.getTypeName() + ' ' + e.getMessage());
        }
    }

    public class Quiet implements Queueable {
        public void execute(QueueableContext qc) {
        }
    }
}
