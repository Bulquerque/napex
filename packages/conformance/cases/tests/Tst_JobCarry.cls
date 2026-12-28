// What a batch's transactions and a finalizer carry on from the transaction before, and what a delivery that is rolled back or fails leaves pending.
@IsTest
private class Tst_JobCarry {
    static void show() {
        System.assertEquals('', String.join(Sb_Carry.log, ' | '));
    }

    static void showDelivery() {
        System.assertEquals('', String.join(Sb_JobCounts.log, ' | '));
    }

    static void deliverAndCallOut(String name) {
        Test.setMock(HttpCalloutMock.class, new Sb_JobCallout.Ok());
        Test.startTest();
        EventBus.publish(new Sb_Event2__e(Note__c = 'sbcount ' + name));
        Test.getEventBus().deliver();
        Sb_JobCounts.log.add(Sb_JobCallout.callout());
        Sb_JobCounts.read('test');
        Test.stopTest();
        showDelivery();
    }

    @IsTest
    static void batch() {
        Test.setMock(HttpCalloutMock.class, new Sb_JobCallout.Ok());
        Test.startTest();
        Database.executeBatch(new Sb_CarryBatch());
        Test.stopTest();
        show();
    }

    @IsTest
    static void finalizer() {
        Test.setMock(HttpCalloutMock.class, new Sb_JobCallout.Ok());
        Test.startTest();
        System.enqueueJob(new Sb_CarryJob());
        Test.stopTest();
        show();
    }

    @IsTest
    static void retriedDelivery() {
        deliverAndCallOut('writes retry');
    }

    @IsTest
    static void failedDelivery() {
        deliverAndCallOut('writes fail');
    }
}
