// What a scheduled job and a batch that is not stateful see of the transient fields set before they were queued.
@IsTest
private class Tst_TransientJobs {
    static String notes() {
        List<String> out = new List<String>();
        for (Account a : [SELECT Name, Description FROM Account WHERE Name LIKE 'Sbpass %' ORDER BY Name]) out.add(a.Name + ': ' + a.Description);
        return String.join(out, '; ');
    }

    @IsTest
    static void scheduled() {
        Sb_PassingSched job = new Sb_PassingSched();
        Test.startTest();
        System.schedule('Sbpass job', '0 0 0 1 1 ? 2035', job);
        Test.stopTest();
        System.assert(false, notes());
    }

    @IsTest
    static void batch() {
        Test.startTest();
        Database.executeBatch(new Sb_PassingBatch());
        Test.stopTest();
        System.assert(false, notes());
    }
}
