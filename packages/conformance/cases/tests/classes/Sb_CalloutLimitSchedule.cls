public class Sb_CalloutLimitSchedule implements Schedulable {
    public void execute(SchedulableContext ctx) {
        Sb_CalloutLimit.read('scheduled');
    }
}
