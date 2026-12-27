@IsTest
private class Tst_LimitsDatabaseTime {
    @IsTest
    static void staysZeroInATest() {
        System.assertEquals(0, Limits.getDatabaseTime(), 'start');
        System.assertEquals(0, Limits.getLimitDatabaseTime(), 'limit');
        List<Account> accounts = new List<Account>();
        for (Integer i = 0; i < 200; i++) accounts.add(new Account(Name = 'Database time ' + i));
        insert accounts;
        System.assertEquals(0, Limits.getDatabaseTime(), 'after DML');
        List<Account> found = [SELECT Id, Name FROM Account];
        System.assertEquals(0, Limits.getDatabaseTime(), 'after a query');
        Test.startTest();
        System.assertEquals(0, Limits.getDatabaseTime(), 'after startTest');
        Test.stopTest();
        System.assertEquals(0, Limits.getDatabaseTime(), 'after stopTest');
    }
}
