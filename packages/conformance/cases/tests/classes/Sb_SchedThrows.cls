public class Sb_SchedThrows implements Database.Batchable<SObject> {
    public List<Account> start(Database.BatchableContext context) {
        Integer zero = 1 / 0;
        return new List<Account>();
    }

    public void execute(Database.BatchableContext context, List<Account> scope) {
    }

    public void finish(Database.BatchableContext context) {
    }
}
