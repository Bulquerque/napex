public class Sb_HeldError implements Database.Batchable<SObject>, Schedulable {
    Object held;

    public Sb_HeldError() {
        held = Database.insert(new Account(), false).getErrors()[0];
    }

    public Database.QueryLocator start(Database.BatchableContext context) {
        return Database.getQueryLocator('SELECT Id FROM Account WHERE Name = \'Sb_Held none\'');
    }

    public void execute(Database.BatchableContext context, List<Account> scope) {
    }

    public void finish(Database.BatchableContext context) {
    }

    public void execute(SchedulableContext context) {
    }
}
