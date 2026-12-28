public class Sb_JobCounts {
    public static List<String> log = new List<String>();

    public static void read(String name) {
        log.add(name + ' queueable ' + Limits.getQueueableJobs() + '/' + Limits.getLimitQueueableJobs()
            + ' email ' + Limits.getEmailInvocations() + '/' + Limits.getLimitEmailInvocations()
            + ' callouts ' + Limits.getCallouts() + '/' + Limits.getLimitCallouts());
    }

    public class Job implements Queueable {
        private String name;
        public Job(String name) {
            this.name = name;
        }
        public void execute(QueueableContext qc) {
            read(name);
        }
    }
}
