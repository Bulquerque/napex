// What System.scheduleBatch returns, the rows it makes, the limits it uses, and what abortJob leaves of them.
String limits() {
    return 'async=' + Limits.getAsyncCalls() + ' queueable=' + Limits.getQueueableJobs() + ' future=' + Limits.getFutureCalls() + ' dml=' + Limits.getDmlStatements() + ' dmlRows=' + Limits.getDmlRows() + ' queries=' + Limits.getQueries();
}
void rows(String id) {
    List<CronTrigger> triggers = [SELECT State, TimesTriggered, CronExpression, NextFireTime, PreviousFireTime, StartTime, EndTime, CreatedDate, OwnerId, CronJobDetail.Name, CronJobDetail.JobType FROM CronTrigger WHERE Id = :id];
    System.debug('triggers=' + triggers.size());
    for (CronTrigger t : triggers) {
        System.debug(t.State + ' ' + t.TimesTriggered + ' previous=' + t.PreviousFireTime + ' end=' + t.EndTime + ' mine=' + (t.OwnerId == UserInfo.getUserId()));
        System.debug(t.CronJobDetail.Name + ' ' + t.CronJobDetail.JobType);
        System.debug(t.CronExpression.replaceAll('[0-9]+', 'N'));
        System.debug('expression is next in user time=' + (t.CronExpression == t.NextFireTime.format('s m H d M \'?\' yyyy')));
        System.debug('start=' + (t.StartTime == null ? null : String.valueOf(Math.round((t.StartTime.getTime() - t.CreatedDate.getTime()) / 60000.0))));
        System.debug('next minutes after created=' + Math.round((t.NextFireTime.getTime() - t.CreatedDate.getTime()) / 60000.0));
        System.debug('next millis=' + t.NextFireTime.millisecond() + ' second is that of created=' + (t.NextFireTime.second() == t.CreatedDate.second()));
    }
    List<AsyncApexJob> jobs = [SELECT JobType, Status, ApexClass.Name, MethodName, JobItemsProcessed, TotalJobItems, NumberOfErrors, ExtendedStatus, CompletedDate FROM AsyncApexJob WHERE CronTriggerId = :id];
    System.debug('jobs of the trigger=' + jobs.size());
    for (AsyncApexJob j : jobs) {
        System.debug(j.JobType + ' ' + j.Status + ' ' + j.ApexClass.Name + ' ' + j.MethodName + ' ' + j.JobItemsProcessed + '/' + j.TotalJobItems + ' errors=' + j.NumberOfErrors + ' ' + j.ExtendedStatus + ' done=' + (j.CompletedDate != null));
    }
    System.debug('jobs of the class=' + [SELECT COUNT() FROM AsyncApexJob WHERE ApexClass.Name = 'Sb_LaterBatch' AND CreatedDate >= :System.now().addSeconds(-5) AND Status != 'Aborted']);
}
System.debug(limits());
String id = System.scheduleBatch(new Sb_LaterBatch(), 'Sb_Later rows', 90, 50);
System.debug(limits());
System.debug(id.left(3) + ' ' + id.length());
rows(id);
System.abortJob(id);
System.debug('-- aborted');
rows(id);
try {
    System.abortJob(id);
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
System.debug('-- without a scope size');
String three = System.scheduleBatch(new Sb_LaterBatch(), 'Sb_Later rows', 1500);
System.debug(three.left(3));
rows(three);
System.abortJob(three);
