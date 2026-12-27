public class Sb_IdBatch implements Schedulable, Database.Batchable<SObject> {
    public void execute(SchedulableContext context) {}
    public Database.QueryLocator start(Database.BatchableContext context) {
        return Database.getQueryLocator('SELECT Id FROM Account WHERE Name = \'SbIdNone\'');
    }
    public void execute(Database.BatchableContext context, List<SObject> scope) {}
    public void finish(Database.BatchableContext context) {}
}
