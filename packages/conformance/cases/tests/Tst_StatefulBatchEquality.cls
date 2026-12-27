// What a stateful batch in a test sees of an AccessLevel and a SaveResult it holds: equality and printed text in start, execute and finish.
@IsTest
private class Tst_StatefulBatchEquality {
    static void run() {
        Test.startTest();
        Database.executeBatch(new Sb_EqBatch());
        Test.stopTest();
    }

    static String note(String step) {
        return [SELECT Description FROM Account WHERE Name = :('Sbeq ' + step)].Description;
    }

    @IsTest
    static void inStart() {
        run();
        System.assert(false, note('start'));
    }

    @IsTest
    static void inExecute() {
        run();
        System.assert(false, note('execute'));
    }

    @IsTest
    static void inFinish() {
        run();
        System.assert(false, note('finish'));
    }
}
