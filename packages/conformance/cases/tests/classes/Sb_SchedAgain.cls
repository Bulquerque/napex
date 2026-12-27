public class Sb_SchedAgain implements Schedulable {
    public void execute(SchedulableContext context) {
        System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60, 10);
        insert new Contact(LastName = 'schedulable');
    }
}
