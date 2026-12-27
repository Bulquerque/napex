// What the transaction after System.scheduleBatch finds of a batch that is still waiting, and of one with no minutes to wait.
for (CronTrigger t : [SELECT Id FROM CronTrigger WHERE CronJobDetail.Name LIKE 'Sb_Next%']) {
    System.abortJob(t.Id);
}
System.scheduleBatch(new Sb_LaterBatch(), 'Sb_Next waits', 90);
// next transaction
for (CronTrigger t : [SELECT Id, State, TimesTriggered, CronJobDetail.Name FROM CronTrigger WHERE CronJobDetail.Name LIKE 'Sb_Next%']) {
    System.debug(t.CronJobDetail.Name + ' ' + t.State + ' ' + t.TimesTriggered);
    System.debug('jobs of the trigger=' + [SELECT COUNT() FROM AsyncApexJob WHERE CronTriggerId = :t.Id]);
    System.abortJob(t.Id);
}
System.debug('jobs of the class=' + [SELECT COUNT() FROM AsyncApexJob WHERE ApexClass.Name = 'Sb_LaterBatch' AND CreatedDate >= :System.now().addSeconds(-60)]);
System.scheduleBatch(new Sb_LaterBatch(), 'Sb_Next now', 0);
// next transaction after 90 seconds
System.debug('triggers=' + [SELECT COUNT() FROM CronTrigger WHERE CronJobDetail.Name = 'Sb_Next now']);
for (AsyncApexJob j : [SELECT JobType, Status, JobItemsProcessed, TotalJobItems FROM AsyncApexJob WHERE ApexClass.Name = 'Sb_LaterBatch' AND CreatedDate >= :System.now().addSeconds(-110) AND Status != 'Aborted' ORDER BY JobType]) {
    System.debug(j.JobType + ' ' + j.Status + ' ' + j.JobItemsProcessed + '/' + j.TotalJobItems);
}
