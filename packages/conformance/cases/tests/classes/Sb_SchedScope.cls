public class Sb_SchedScope implements Database.Batchable<SObject> {
    public Database.QueryLocator start(Database.BatchableContext context) {
        insert new Contact(LastName = 'start');
        return Database.getQueryLocator('SELECT Id FROM Account');
    }

    public void execute(Database.BatchableContext context, List<Account> scope) {
        insert new Contact(LastName = 'execute ' + scope.size() + ' batch=' + System.isBatch() + ' scheduled=' + System.isScheduled());
    }

    public void finish(Database.BatchableContext context) {
        AsyncApexJob j = [SELECT JobType, Status, CronTriggerId, ParentJobId FROM AsyncApexJob WHERE Id = :context.getJobId()];
        insert new Contact(LastName = 'finish ' + j.JobType + ' ' + j.Status + ' cron=' + (j.CronTriggerId != null) + ' parent=' + (j.ParentJobId != null));
    }
}
