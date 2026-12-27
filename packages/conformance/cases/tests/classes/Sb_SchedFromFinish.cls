public class Sb_SchedFromFinish implements Database.Batchable<SObject> {
    public List<Account> start(Database.BatchableContext context) {
        return new List<Account>();
    }

    public void execute(Database.BatchableContext context, List<Account> scope) {
    }

    public void finish(Database.BatchableContext context) {
        System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60, 10);
        insert new Contact(LastName = 'finish');
    }
}
