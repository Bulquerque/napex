// What becomes of jobs that hold a value the org cannot serialize, once the transaction that queued them has ended.
for (CronTrigger t : [SELECT Id FROM CronTrigger WHERE CronJobDetail.Name LIKE 'Sb_Held%']) {
    System.abortJob(t.Id);
}
Database.executeBatch(new Sb_HeldError());
System.scheduleBatch(new Sb_HeldError(), 'Sb_Held now', 0);
// next transaction after 90 seconds
for (CronTrigger t : [SELECT State, TimesTriggered FROM CronTrigger WHERE CronJobDetail.Name = 'Sb_Held now' AND State != 'DELETED']) {
    System.debug('trigger ' + t.State + ' ' + t.TimesTriggered);
}
for (AsyncApexJob j : [SELECT JobType, Status, JobItemsProcessed, TotalJobItems, NumberOfErrors, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name = 'Sb_HeldError' ORDER BY CreatedDate DESC LIMIT 1]) {
    System.debug(j.JobType + ' ' + j.Status + ' ' + j.JobItemsProcessed + '/' + j.TotalJobItems + ' errors=' + j.NumberOfErrors + ' ' + (j.ExtendedStatus == null ? null : j.ExtendedStatus.replaceAll('00D[A-Za-z0-9]{12,15}', '<org>')));
}
for (CronTrigger t : [SELECT Id FROM CronTrigger WHERE CronJobDetail.Name LIKE 'Sb_Held%']) {
    System.abortJob(t.Id);
}
