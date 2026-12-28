// What EventBus.TriggerContext answers outside a trigger after event triggers ran, in the same method and in later ones. Observations are reported through Assert.fail.
@IsTest
private class Tst_TriggerContextLeftover {
    static List<String> log = new List<String>();

    static void report() {
        Assert.fail(String.join(log, ' | '));
    }

    static void read(String step) {
        EventBus.TriggerContext c = EventBus.TriggerContext.currentContext();
        log.add(step + ' retries=' + c.retries + ' lastError=' + c.lastError);
    }

    static void leave(String kind, Integer times) {
        EventBus.publish(new Sb_Event2__e(Note__c = 'sbre ' + kind));
        for (Integer i = 0; i < times; i++) Test.getEventBus().deliver();
    }

    @IsTest
    static void a_reads() {
        read('start');
        report();
    }

    @IsTest
    static void b_leaves() {
        leave('twice', 3);
        read('left');
        report();
    }

    @IsTest
    static void c_reads() {
        read('start');
        report();
    }

    @IsTest
    static void d_leavesAfterAnEarlierMethod() {
        read('start');
        leave('once', 2);
        read('left');
        report();
    }

    @IsTest
    static void e_anotherTrigger() {
        leave('once', 2);
        read('left');
        EventBus.publish(new Sb_Event__e(Note__c = 'sbre other'));
        Test.getEventBus().deliver();
        read('other');
        report();
    }

    @IsTest
    static void f_reads() {
        read('start');
        report();
    }

    @IsTest
    static void g_runsOut() {
        leave('always', 12);
        read('spent');
        report();
    }

    @IsTest
    static void h_reads() {
        read('start');
        report();
    }

    @IsTest
    static void i_leavesAtStopTest() {
        Test.startTest();
        leave('once', 0);
        Test.stopTest();
        read('stopped');
        Test.getEventBus().deliver();
        read('retried');
        report();
    }
}
