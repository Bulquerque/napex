// The runtime type an Object shows for the Ids only a test can get: of contexts, handlers and the test's own methods.
@IsTest
private class Tst_IdRuntimeTypes {
    static String k(Object o) {
        if (o == null) return 'null';
        try {
            Date d = (Date) o;
            return 'Date';
        } catch (System.TypeException e) {
            return e.getMessage().substringBetween('runtime type ', ' to ');
        }
    }

    static void note(String text) {
        insert new Account(Name = text);
    }

    static String noted() {
        List<String> out = new List<String>();
        for (Account a : [SELECT Name FROM Account ORDER BY Name]) out.add(a.Name);
        return String.join(out, '; ');
    }

    private class Installed implements InstallHandler {
        public void onInstall(InstallContext ctx) {
            note('install ' + k(ctx.organizationId()) + ' ' + k(ctx.installerId()));
        }
    }

    private class Removed implements UninstallHandler {
        public void onUninstall(UninstallContext ctx) {
            note('uninstall ' + k(ctx.organizationId()) + ' ' + k(ctx.uninstallerId()));
        }
    }

    private class Queued implements Queueable, Finalizer {
        public void execute(QueueableContext ctx) {
            System.attachFinalizer(this);
            note('queueable ' + k(ctx.getJobId()));
        }
        public void execute(FinalizerContext ctx) {
            note('finalizer ' + k(ctx.getAsyncApexJobId()));
        }
    }

    @IsTest
    static void pricebook() {
        System.assert(false, k(Test.getStandardPricebookId()));
    }

    @IsTest
    static void install() {
        Test.testInstall(new Installed(), null);
        System.assert(false, noted());
    }

    @IsTest
    static void uninstall() {
        Test.testUninstall(new Removed());
        System.assert(false, noted());
    }

    @IsTest
    static void queueable() {
        Test.startTest();
        System.enqueueJob(new Queued());
        Test.stopTest();
        System.assert(false, noted());
    }

    @IsTest
    static void scheduled() {
        Test.startTest();
        System.schedule('SbIdTypesTest', '0 0 0 1 1 ?', new Sb_IdScheduled());
        Test.stopTest();
        System.assert(false, 'ran ' + noted());
    }

    @IsTest
    static void batch() {
        insert new Account(Name = 'batch row');
        Test.startTest();
        Database.executeBatch(new Sb_IdBatched());
        Test.stopTest();
        System.assert(false, noted());
    }

    @IsTest
    static void sendError() {
        Contact c = new Contact(LastName = 'Sb');
        insert c;
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        mail.setTargetObjectId(c.Id);
        mail.setSubject('Sb');
        mail.setPlainTextBody('Sb');
        Messaging.SendEmailResult result = Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{ mail }, false)[0];
        System.assert(false, result.isSuccess() ? 'sent' : result.getErrors()[0].getStatusCode() + ' ' + k(result.getErrors()[0].getTargetObjectId()));
    }
}
