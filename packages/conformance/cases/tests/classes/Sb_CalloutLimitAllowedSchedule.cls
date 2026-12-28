public class Sb_CalloutLimitAllowedSchedule implements Schedulable, Database.AllowsCallouts {
    public void execute(SchedulableContext ctx) {
        Sb_CalloutLimit.read('allowed scheduled');
    }
}
