@IsTest
private class Tst_StatefulBatchKeeps {
    static void run(String phase, String kind) {
        String thrown = 'returned';
        try {
            Test.startTest();
            Database.executeBatch(new Sb_KeepBatch(phase, kind));
            Test.stopTest();
        } catch (Exception e) {
            thrown = e.getTypeName() + ': ' + e.getMessage();
        }
        List<String> lines = new List<String>{ thrown };
        for (Account a : [SELECT Name, Description FROM Account WHERE Name LIKE 'Sb_Keep %' ORDER BY Name]) {
            lines.add(a.Name + ' ' + a.Description);
        }
        for (AsyncApexJob job : [SELECT Status, ExtendedStatus, JobItemsProcessed, TotalJobItems, NumberOfErrors FROM AsyncApexJob WHERE JobType = 'BatchApex']) {
            String detail = job.ExtendedStatus == null ? null : job.ExtendedStatus.replaceAll('00D[A-Za-z0-9]{12,15}', '<org>');
            lines.add(job.Status + ' | ' + detail + ' | ' + job.JobItemsProcessed + '/' + job.TotalJobItems + ' errors ' + job.NumberOfErrors);
        }
        System.assert(false, String.join(lines, '; '));
    }

    @IsTest
    static void errorInExecute() {
        run('execute', 'error');
    }

    @IsTest
    static void upsertInExecute() {
        run('execute', 'upsert');
    }

    @IsTest
    static void deleteInExecute() {
        run('execute', 'delete');
    }

    @IsTest
    static void errorsInExecute() {
        run('execute', 'errors');
    }

    @IsTest
    static void errorInFinish() {
        run('finish', 'error');
    }

    @IsTest
    static void errorInStart() {
        run('start', 'error');
    }

    @IsTest
    static void transientInExecute() {
        run('execute', 'transient');
    }

    @IsTest
    static void transientInQueueable() {
        Test.startTest();
        System.enqueueJob(new Sb_KeepJob());
        Test.stopTest();
        System.assert(false, [SELECT Description FROM Account WHERE Name = 'Sb_Keep job'].Description);
    }
}
