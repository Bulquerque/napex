// The callout limit each kind of job reads, with and without Database.AllowsCallouts.
@IsTest
private class Tst_JobCalloutLimits {
    static void read(String name) {
        Sb_CalloutLimit.read(name);
    }

    static void show() {
        System.assertEquals('', String.join(Sb_CalloutLimit.log, ' | '));
    }

    public class Fin implements Finalizer {
        String name;
        public Fin(String name) {
            this.name = name;
        }
        public void execute(FinalizerContext ctx) {
            read(name);
        }
    }

    public class AllowedFin implements Finalizer, Database.AllowsCallouts {
        String name;
        public AllowedFin(String name) {
            this.name = name;
        }
        public void execute(FinalizerContext ctx) {
            read(name);
        }
    }

    public class Plain implements Queueable {
        String name;
        Finalizer fin;
        public Plain(String name, Finalizer fin) {
            this.name = name;
            this.fin = fin;
        }
        public void execute(QueueableContext ctx) {
            System.attachFinalizer(fin);
            read(name);
        }
    }

    public class Allowed implements Queueable, Database.AllowsCallouts {
        String name;
        Finalizer fin;
        public Allowed(String name, Finalizer fin) {
            this.name = name;
            this.fin = fin;
        }
        public void execute(QueueableContext ctx) {
            System.attachFinalizer(fin);
            read(name);
        }
    }

    public class Publishes implements Queueable {
        public void execute(QueueableContext ctx) {
            EventBus.publish(new Sb_Event2__e(Note__c = 'sblimit event of a queueable'));
        }
    }

    public class CallingFin implements Finalizer {
        public void execute(FinalizerContext ctx) {
            read('finalizer');
            Sb_CalloutLimit.log.add(Sb_JobCallout.callout());
            read('finalizer after');
        }
    }

    public class CallingThenFin implements Queueable, Database.AllowsCallouts {
        public void execute(QueueableContext ctx) {
            System.attachFinalizer(new CallingFin());
            Sb_CalloutLimit.log.add(Sb_JobCallout.callout());
            read('queueable after');
        }
    }

    public class WritesThenFin implements Queueable {
        public void execute(QueueableContext ctx) {
            System.attachFinalizer(new CallingFin());
            insert new Account(Name = 'Sb limit');
        }
    }

    public class WritesThenFails implements Queueable {
        public void execute(QueueableContext ctx) {
            System.attachFinalizer(new CallingFin());
            insert new Account(Name = 'Sb limit');
            Integer x = 1 / 0;
        }
    }

    @future
    static void later() {
        read('future');
    }

    @future(callout=true)
    static void allowedLater() {
        read('allowed future');
    }

    @IsTest
    static void queueables() {
        read('test');
        Test.startTest();
        System.enqueueJob(new Plain('queueable', new Fin('its finalizer')));
        System.enqueueJob(new Plain('queueable 2', new AllowedFin('its allowed finalizer')));
        System.enqueueJob(new Allowed('allowed queueable', new Fin('its finalizer')));
        System.enqueueJob(new Allowed('allowed queueable 2', new AllowedFin('its allowed finalizer')));
        Test.stopTest();
        read('after stopTest');
        show();
    }

    @IsTest
    static void futures() {
        Test.startTest();
        later();
        allowedLater();
        Test.stopTest();
        show();
    }

    @IsTest
    static void plainBatch() {
        Test.startTest();
        Database.executeBatch(new Sb_CalloutLimitBatch());
        Test.stopTest();
        show();
    }

    @IsTest
    static void allowedBatch() {
        Test.startTest();
        Database.executeBatch(new Sb_CalloutLimitAllowedBatch());
        Test.stopTest();
        show();
    }

    @IsTest
    static void scheduledJobs() {
        Test.startTest();
        System.schedule('Sb limit plain', '0 0 0 1 1 ? 2099', new Sb_CalloutLimitSchedule());
        System.schedule('Sb limit allowed', '0 0 0 1 1 ? 2099', new Sb_CalloutLimitAllowedSchedule());
        Test.stopTest();
        show();
    }

    @IsTest
    static void eventTriggers() {
        EventBus.publish(new Sb_Event2__e(Note__c = 'sblimit event'));
        Test.getEventBus().deliver();
        Test.startTest();
        System.enqueueJob(new Publishes());
        Test.stopTest();
        Test.getEventBus().deliver();
        show();
    }

    @IsTest
    static void calloutOfAFinalizer() {
        Test.setMock(HttpCalloutMock.class, new Sb_JobCallout.Ok());
        Test.startTest();
        System.enqueueJob(new Plain('queueable', new CallingFin()));
        Test.stopTest();
        show();
    }

    @IsTest
    static void calloutBeforeAndInAFinalizer() {
        Test.setMock(HttpCalloutMock.class, new Sb_JobCallout.Ok());
        Test.startTest();
        System.enqueueJob(new CallingThenFin());
        Test.stopTest();
        show();
    }

    @IsTest
    static void calloutOfAFinalizerAfterDml() {
        Test.setMock(HttpCalloutMock.class, new Sb_JobCallout.Ok());
        Test.startTest();
        System.enqueueJob(new WritesThenFin());
        Test.stopTest();
        show();
    }

    @IsTest
    static void calloutOfAFinalizerAfterAFailedInsert() {
        Test.setMock(HttpCalloutMock.class, new Sb_JobCallout.Ok());
        try {
            Test.startTest();
            System.enqueueJob(new WritesThenFails());
            Test.stopTest();
        } catch (Exception e) {
            Sb_CalloutLimit.log.add(e.getTypeName());
        }
        show();
    }
}
