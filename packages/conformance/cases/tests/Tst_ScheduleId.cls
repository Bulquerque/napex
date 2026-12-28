@IsTest
private class Tst_ScheduleId {
    @IsTest
    static void triggerIdAtStopTest() {
        Test.startTest();
        String id = System.schedule('Sb_Trigger id', '0 0 0 1 1 ? 2099', new Sb_TriggerIdSaver());
        CronTrigger t = [SELECT Id FROM CronTrigger WHERE Id = :id];
        AsyncApexJob queued = [SELECT CronTriggerId FROM AsyncApexJob WHERE CronTriggerId = :id];
        Test.stopTest();
        Account a = [SELECT Name, Site, Description FROM Account];
        System.assert(false, 'R: returned=' + id.length()
            + ' name=' + a.Name.length() + ' site=' + a.Site.length() + ' valueOf=' + a.Description.length()
            + ' site==returned ' + (a.Site == id)
            + ' site==row ' + (a.Site == String.valueOf(t.Id))
            + ' asId==returned ' + ((Id) a.Site == id)
            + ' job==returned ' + (queued.CronTriggerId == id)
            + ' jobText=' + String.valueOf(queued.CronTriggerId).length());
    }

    @IsTest
    static void abortTheReturnedText() {
        Test.startTest();
        String id = System.schedule('Sb_Trigger id', '0 0 0 1 1 ? 2099', new Sb_TriggerIdSaver());
        System.abortJob(id);
        Test.stopTest();
        System.assert(false, 'R: cron=' + [SELECT COUNT() FROM CronTrigger WHERE Id = :id] + ' ran=' + [SELECT COUNT() FROM Account]);
    }
}
