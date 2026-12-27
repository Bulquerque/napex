@IsTest
private class Tst_ScheduleBatch {
    static void accounts(Integer count) {
        List<Account> out = new List<Account>();
        for (Integer i = 0; i < count; i++) out.add(new Account(Name = 'a' + i));
        insert out;
    }

    static String ran() {
        List<String> out = new List<String>();
        for (Contact c : [SELECT LastName FROM Contact ORDER BY CreatedDate, Id]) out.add(c.LastName);
        return String.join(out, ',');
    }

    static String jobs() {
        List<String> out = new List<String>();
        for (AsyncApexJob j : [SELECT JobType, Status, ApexClass.Name, CronTriggerId, JobItemsProcessed, TotalJobItems, NumberOfErrors FROM AsyncApexJob]) {
            out.add(j.JobType + ' ' + j.Status + ' ' + j.ApexClass.Name + ' cron=' + (j.CronTriggerId != null) + ' ' + j.JobItemsProcessed + '/' + j.TotalJobItems + ' errors=' + j.NumberOfErrors);
        }
        out.sort();
        return String.join(out, ',');
    }

    static String triggers() {
        List<String> out = new List<String>();
        for (CronTrigger t : [SELECT State, TimesTriggered, CronJobDetail.Name, CronJobDetail.JobType FROM CronTrigger]) {
            out.add(t.State + ' ' + t.TimesTriggered + ' ' + t.CronJobDetail.Name + ' ' + t.CronJobDetail.JobType);
        }
        out.sort();
        return String.join(out, ',');
    }

    static String state() {
        return 'ran=' + ran() + ' jobs=' + jobs() + ' cron=' + triggers() + ' async=' + Limits.getAsyncCalls();
    }

    static String stopped(Database.Batchable<SObject> job, Integer size) {
        Test.startTest();
        System.scheduleBatch(job, 'Sb batch', 60, size);
        try {
            Test.stopTest();
        } catch (Exception e) {
            return e.getTypeName() + ': ' + e.getMessage() + ' ' + state();
        }
        return state();
    }

    @IsTest
    static void beforeStopTest() {
        accounts(1);
        Test.startTest();
        System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60, 10);
        System.assert(false, 'R: ' + state());
    }

    @IsTest
    static void oneScope() {
        accounts(3);
        System.assert(false, 'R: ' + stopped(new Sb_SchedScope(), 3));
    }

    @IsTest
    static void moreRowsThanTheScope() {
        accounts(3);
        System.assert(false, 'R: ' + stopped(new Sb_SchedScope(), 2));
    }

    @IsTest
    static void noRows() {
        System.assert(false, 'R: ' + stopped(new Sb_SchedScope(), 2));
    }

    @IsTest
    static void scopeOfTwoThousandAndOneRows() {
        accounts(2001);
        System.assert(false, 'R: ' + stopped(new Sb_SchedScope(), 5000).left(1500));
    }

    @IsTest
    static void defaultScope() {
        accounts(201);
        Test.startTest();
        System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60);
        try {
            Test.stopTest();
        } catch (Exception e) {
            System.assert(false, 'R: ' + e.getTypeName() + ': ' + e.getMessage() + ' ' + state());
        }
        System.assert(false, 'R: ' + state());
    }

    @IsTest
    static void defaultScopeFull() {
        accounts(200);
        Test.startTest();
        System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60);
        Test.stopTest();
        System.assert(false, 'R: ' + state());
    }

    @IsTest
    static void withoutStartTest() {
        accounts(1);
        System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60, 10);
        System.assert(false, 'R: ' + state());
    }

    @IsTest
    static void abortedBeforeStopTest() {
        accounts(1);
        Test.startTest();
        Id id = System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60, 10);
        System.abortJob(id);
        Test.stopTest();
        System.assert(false, 'R: ' + state());
    }

    @IsTest
    static void abortedAfterStopTest() {
        accounts(1);
        Test.startTest();
        Id id = System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60, 10);
        Test.stopTest();
        try {
            System.abortJob(id);
        } catch (Exception e) {
            System.assert(false, 'R: ' + e.getTypeName() + ': ' + e.getMessage());
        }
        System.assert(false, 'R: ' + state());
    }

    @IsTest
    static void nameOfAScheduledClass() {
        System.schedule('Sb batch', '0 0 0 * * ?', new Sb_SchedTop());
        try {
            System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60, 10);
        } catch (Exception e) {
            System.assert(false, 'R: ' + e.getTypeName() + ': ' + e.getMessage());
        }
        System.assert(false, 'R: ' + triggers());
    }

    class Que implements Queueable {
        public void execute(QueueableContext context) {
            Id id = System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60, 10);
            insert new Contact(LastName = 'queueable ' + String.valueOf(id).left(3) + ' async=' + Limits.getAsyncCalls());
        }
    }

    static String queued() {
        AsyncApexJob j = [SELECT Id, Status, JobType, MethodName, ParentJobId, ExtendedStatus, CompletedDate, CreatedById, CronTriggerId FROM AsyncApexJob WHERE JobType = 'BatchApex'];
        return String.valueOf(j.Id).left(3) + ' method=' + j.MethodName + ' parent=' + j.ParentJobId + ' extended=' + j.ExtendedStatus + ' done=' + (j.CompletedDate != null) + ' mine=' + (j.CreatedById == UserInfo.getUserId()) + ' cron=' + j.CronTriggerId;
    }

    @IsTest
    static void triggerAndJobAfterStopTest() {
        Test.startTest();
        Id id = System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60, 10);
        CronTrigger before = [SELECT NextFireTime FROM CronTrigger];
        Test.stopTest();
        CronTrigger t = [SELECT CronExpression, NextFireTime, PreviousFireTime, StartTime FROM CronTrigger];
        System.assert(false, 'R: ' + queued() + ' expression=' + t.CronExpression + ' same next=' + (t.NextFireTime == before.NextFireTime) + ' start=next ' + (t.StartTime == t.NextFireTime) + ' previous=' + t.PreviousFireTime);
    }

    @IsTest
    static void abortTheQueuedJob() {
        Test.startTest();
        System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60, 10);
        Test.stopTest();
        System.abortJob([SELECT Id FROM AsyncApexJob].Id);
        System.assert(false, 'R: ' + state());
    }

    @IsTest
    static void startThatThrows() {
        System.assert(false, 'R: ' + stopped(new Sb_SchedThrows(), 2));
    }

    @IsTest
    static void scheduledBeforeStartTest() {
        System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60, 10);
        Test.startTest();
        Test.stopTest();
        System.assert(false, 'R: ' + state());
    }

    @IsTest
    static void scheduledAfterStopTest() {
        Test.startTest();
        Test.stopTest();
        System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60, 10);
        System.assert(false, 'R: ' + state());
    }

    @IsTest
    static void scheduledByAQueueable() {
        Test.startTest();
        System.enqueueJob(new Que());
        Test.stopTest();
        System.assert(false, 'R: ' + state());
    }

    @IsTest
    static void twoOfThem() {
        Test.startTest();
        System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 600, 10);
        System.scheduleBatch(new Sb_SchedScope(), 'Sb batch two', 60);
        Test.stopTest();
        System.assert(false, 'R: ' + state());
    }

    @IsTest
    static void emptyName() {
        try {
            System.scheduleBatch(new Sb_SchedScope(), '', 60, 10);
        } catch (Exception e) {
            System.assert(false, 'R: caught ' + e.getTypeName() + ': ' + e.getMessage());
        }
        System.assert(false, 'R: ' + triggers());
    }

    @IsTest
    static void blankName() {
        try {
            System.scheduleBatch(new Sb_SchedScope(), ' ', 60, 10);
        } catch (Exception e) {
            System.assert(false, 'R: caught ' + e.getTypeName() + ': ' + e.getMessage());
        }
        System.assert(false, 'R: ' + triggers());
    }

    static void emptyWith(Database.Batchable<SObject> job, Integer minutes, Integer size) {
        try {
            System.scheduleBatch(job, '', minutes, size);
        } catch (Exception e) {
            System.assert(false, 'R: caught ' + e.getTypeName() + ': ' + e.getMessage());
        }
        System.assert(false, 'R: ' + triggers());
    }

    @IsTest
    static void emptyNameAndNegativeMinutes() {
        emptyWith(new Sb_SchedScope(), -1, 10);
    }

    @IsTest
    static void emptyNameAndNullMinutes() {
        emptyWith(new Sb_SchedScope(), null, 10);
    }

    @IsTest
    static void emptyNameAndNullJob() {
        emptyWith(null, 60, 10);
    }

    @IsTest
    static void emptyNameAndScopeOfZero() {
        emptyWith(new Sb_SchedScope(), 60, 0);
    }

    @IsTest
    static void minutesZeroRow() {
        Id id = System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 0, 10);
        CronTrigger t = [SELECT State, NextFireTime, StartTime, CreatedDate FROM CronTrigger WHERE Id = :id];
        System.assert(false, 'R: ' + t.State + ' next-created=' + (t.NextFireTime.getTime() - t.CreatedDate.getTime()) / 1000 + ' start=next ' + (t.StartTime == t.NextFireTime));
    }

    @IsTest
    static void scheduledByAScheduledJob() {
        Test.startTest();
        System.schedule('Sb again', '0 0 0 * * ?', new Sb_SchedAgain());
        Test.stopTest();
        System.assert(false, 'R: ' + state());
    }

    @IsTest
    static void scheduledByABatchFinish() {
        Test.startTest();
        Database.executeBatch(new Sb_SchedFromFinish());
        Test.stopTest();
        System.assert(false, 'R: ' + state());
    }

    @IsTest
    static void rolledBack() {
        Test.startTest();
        Savepoint before = Database.setSavepoint();
        System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60, 10);
        Database.rollback(before);
        String between = state();
        Test.stopTest();
        System.assert(false, 'R: ' + between + ' then ' + state());
    }

    @IsTest
    static void nameTakenAgainAfterRollback() {
        Test.startTest();
        Savepoint before = Database.setSavepoint();
        System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60, 10);
        Database.rollback(before);
        System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60, 10);
        Test.stopTest();
        System.assert(false, 'R: ' + state());
    }

    @IsTest
    static void batchNameTakenByAClassAfterRollback() {
        Test.startTest();
        Savepoint before = Database.setSavepoint();
        System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60, 10);
        Database.rollback(before);
        System.schedule('Sb batch', '0 0 0 * * ?', new Sb_SchedTop());
        Test.stopTest();
        System.assert(false, 'R: ' + state() + ' runs=' + Sb_SchedTop.runs);
    }

    @IsTest
    static void classNameTakenByABatchAfterRollback() {
        Test.startTest();
        Savepoint before = Database.setSavepoint();
        System.schedule('Sb batch', '0 0 0 * * ?', new Sb_SchedTop());
        Database.rollback(before);
        System.scheduleBatch(new Sb_SchedScope(), 'Sb batch', 60, 10);
        Test.stopTest();
        System.assert(false, 'R: ' + state());
    }
}
