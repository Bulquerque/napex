public class Sb_JobCountsSchedule implements Schedulable {
    public void execute(SchedulableContext ctx) {
        Sb_JobCounts.read('scheduled');
    }
}
