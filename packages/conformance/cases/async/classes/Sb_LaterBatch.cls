public class Sb_LaterBatch implements Database.Batchable<SObject> {
    public Database.QueryLocator start(Database.BatchableContext context) {
        return Database.getQueryLocator('SELECT Id FROM Account WHERE Name = \'Sb_Later none\'');
    }

    public void execute(Database.BatchableContext context, List<Account> scope) {
    }

    public void finish(Database.BatchableContext context) {
    }
}
