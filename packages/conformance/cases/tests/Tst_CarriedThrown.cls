@IsTest
private class Tst_CarriedThrown {
    class CarriedException extends Exception {}

    class Job implements Queueable {
        Exception held;

        Job(Exception held) {
            this.held = held;
        }

        public void execute(QueueableContext context) {
            System.attachFinalizer(new Report());
            throw held;
        }
    }

    class Report implements Finalizer {
        public void execute(FinalizerContext context) {
            Exception e = context.getException();
            insert new Account(Name = 'Sb_Carried report', Description = e.getTypeName() + '|' + e.getMessage() + '|' + e.getLineNumber() + '|' + e.getStackTraceString());
        }
    }

    static Exception made(Boolean own) {
        try {
            if (own) {
                throw new CarriedException('own');
            }
            throw new MathException('platform');
        } catch (Exception e) {
            return e;
        }
    }

    static void uncaught(Boolean own) {
        Test.startTest();
        System.enqueueJob(new Job(made(own)));
        Test.stopTest();
    }

    static void caught(Boolean own) {
        String seen = 'nothing thrown';
        Test.startTest();
        System.enqueueJob(new Job(made(own)));
        try {
            Test.stopTest();
        } catch (Exception e) {
            seen = e.getTypeName() + '|' + e.getMessage() + '|' + e.getLineNumber() + '|' + e.getStackTraceString();
        }
        List<Account> reports = [SELECT Description FROM Account WHERE Name = 'Sb_Carried report'];
        System.assert(false, seen + ' / ' + (reports.isEmpty() ? 'no report' : reports[0].Description));
    }

    @IsTest
    static void uncaughtOwn() {
        uncaught(true);
    }

    @IsTest
    static void uncaughtPlatform() {
        uncaught(false);
    }

    @IsTest
    static void caughtOwn() {
        caught(true);
    }

    @IsTest
    static void caughtPlatform() {
        caught(false);
    }
}
