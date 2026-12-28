public class Sb_TriggerIdSaver implements Schedulable {
    public void execute(SchedulableContext context) {
        Id fired = context.getTriggerId();
        String text = context.getTriggerId();
        insert new Account(Name = fired, Site = text, Description = String.valueOf(context.getTriggerId()));
    }
}
