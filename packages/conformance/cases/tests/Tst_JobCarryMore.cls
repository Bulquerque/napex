// Whether a batch transaction keeps the savepoint, SOSL and publish counts of the one before, and whether it or a finalizer takes a setup write after other DML.
@IsTest
private class Tst_JobCarryMore {
    static void show() {
        System.assertEquals('', String.join(Sb_Carry.log, ' | '));
    }

    @IsTest
    static void batch() {
        Test.setMock(HttpCalloutMock.class, new Sb_JobCallout.Ok());
        Test.startTest();
        Database.executeBatch(new Sb_CarryMoreBatch());
        Test.stopTest();
        show();
    }

    @IsTest
    static void batchWritesSetup() {
        Test.startTest();
        Database.executeBatch(new Sb_CarryMixedBatch());
        Test.stopTest();
        show();
    }

    @IsTest
    static void finalizerWritesSetup() {
        Test.startTest();
        System.enqueueJob(new Sb_CarryMixed.Job());
        Test.stopTest();
        show();
    }
}
