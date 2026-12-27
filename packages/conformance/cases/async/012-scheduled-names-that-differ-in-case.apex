// Whether two scheduled jobs may have names that differ only in case, for System.schedule and System.scheduleBatch.
for (CronTrigger t : [SELECT Id FROM CronTrigger WHERE CronJobDetail.Name LIKE 'Sb_Case%']) {
    System.abortJob(t.Id);
}
void attempt(String name, Boolean batch) {
    try {
        if (batch) {
            System.scheduleBatch(new Sb_LaterBatch(), name, 90);
        } else {
            System.schedule(name, '0 0 0 1 1 ? 2035', new Sb_LaterSched());
        }
        System.debug('scheduled ' + name);
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
}
attempt('Sb_Case one', false);
attempt('SB_CASE ONE', false);
attempt('sb_case one', true);
attempt('Sb_Case two', true);
attempt('SB_CASE TWO', true);
attempt('sb_case two', false);
for (CronTrigger t : [SELECT Id, CronJobDetail.Name FROM CronTrigger WHERE CronJobDetail.Name LIKE 'Sb_Case%' ORDER BY CreatedDate, Id]) {
    System.debug(t.CronJobDetail.Name);
    System.abortJob(t.Id);
}
