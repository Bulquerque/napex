// EventBus.TriggerContext in a test method outside a trigger, after an event trigger has run in the same method. Observations are reported through Assert.fail.
@IsTest
private class Tst_TriggerContextAfter {
    static List<String> log = new List<String>();

    static void report() {
        Assert.fail(String.join(log, ' | '));
    }

    static void read(String step) {
        EventBus.TriggerContext c = EventBus.TriggerContext.currentContext();
        log.add(step + ' retries=' + c.retries + ' lastError=' + c.lastError + ' checkpoint=' + c.getResumeCheckpoint());
    }

    static void set(String replayId) {
        try {
            EventBus.TriggerContext.currentContext().setResumeCheckpoint(replayId);
            log.add('set [' + replayId + '] taken');
        } catch (Exception e) {
            log.add('set [' + replayId + '] ' + e.getTypeName() + ': ' + e.getMessage());
        }
        read('after');
    }

    @IsTest
    static void afterADelivery() {
        EventBus.publish(new Sb_Event2__e(Note__c = 'sbre ok'));
        Test.getEventBus().deliver();
        read('delivered');
        set('1');
        set('7');
        report();
    }

    @IsTest
    static void whileARetryWaits() {
        EventBus.publish(new Sb_Event2__e(Note__c = 'sbre once'));
        Test.getEventBus().deliver();
        read('asked');
        set('1');
        Test.getEventBus().deliver();
        read('retried');
        report();
    }
}
