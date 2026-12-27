// What scheduling or starting a job that holds a value the org cannot serialize answers in anonymous Apex, and what it leaves.
String left() {
    return 'cron=' + [SELECT COUNT() FROM CronTrigger WHERE CronJobDetail.Name LIKE 'Sb_Held%'] + ' jobs=' + [SELECT COUNT() FROM AsyncApexJob WHERE ApexClass.Name = 'Sb_HeldError' AND CreatedDate >= :System.now().addSeconds(-5)] + ' async=' + Limits.getAsyncCalls();
}
try {
    System.scheduleBatch(new Sb_HeldError(), 'Sb_Held batch', 90);
    System.debug('scheduleBatch returned');
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
System.debug(left());
try {
    System.schedule('Sb_Held schedule', '0 0 0 1 1 ? 2035', new Sb_HeldError());
    System.debug('schedule returned');
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
System.debug(left());
try {
    Database.executeBatch(new Sb_HeldError());
    System.debug('executeBatch returned');
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
System.debug(left());
for (CronTrigger t : [SELECT Id FROM CronTrigger WHERE CronJobDetail.Name LIKE 'Sb_Held%']) {
    System.abortJob(t.Id);
}
