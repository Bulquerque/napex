// What scheduling or starting a job that holds a value the org cannot serialize answers in a test, and what it leaves.
@IsTest
private class Tst_UnserializableJobs {
    static String left() {
        List<String> ran = new List<String>();
        for (Account a : [SELECT Name FROM Account WHERE Name LIKE 'Sbhold%' ORDER BY Name]) ran.add(a.Name);
        List<String> jobs = new List<String>();
        for (AsyncApexJob j : [SELECT JobType, Status FROM AsyncApexJob ORDER BY JobType]) jobs.add(j.JobType + ' ' + j.Status);
        return 'cron=' + [SELECT COUNT() FROM CronTrigger WHERE CronJobDetail.Name LIKE 'Sbhold%'] + ' jobs=' + jobs + ' ran=' + ran + ' async=' + Limits.getAsyncCalls();
    }

    static void report(String how) {
        String thrown = 'returned';
        Test.startTest();
        try {
            if (how == 'scheduleBatch') System.scheduleBatch(new Sb_HoldsBatch(), 'Sbhold job', 60);
            else if (how == 'schedule') System.schedule('Sbhold job', '0 0 0 1 1 ? 2035', new Sb_HoldsBatch());
            else Database.executeBatch(new Sb_HoldsBatch());
        } catch (Exception e) {
            thrown = e.getTypeName() + ': ' + e.getMessage();
        }
        String before = thrown + ' | ' + left();
        try {
            Test.stopTest();
        } catch (Exception e) {
            before += ' | stopTest ' + e.getTypeName() + ': ' + e.getMessage() + ' null=' + (e.getMessage() == null);
        }
        System.assert(false, before + ' | after ' + left());
    }

    @IsTest
    static void scheduleBatch() {
        report('scheduleBatch');
    }

    @IsTest
    static void schedule() {
        report('schedule');
    }

    @IsTest
    static void executeBatch() {
        report('executeBatch');
    }
}
