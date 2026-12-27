public class Sb_IdScheduled implements Schedulable {
    public void execute(SchedulableContext ctx) {
        String type;
        try {
            Date d = (Date) (Object) ctx.getTriggerId();
        } catch (System.TypeException e) {
            type = e.getMessage().substringBetween('runtime type ', ' to ');
        }
        insert new Account(Name = 'schedulable ' + type);
    }
}
