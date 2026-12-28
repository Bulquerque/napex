// EventBus.TriggerContext in a test method outside a trigger, where no event trigger has run. Observations are reported through Assert.fail.
@IsTest
private class Tst_TriggerContextOutside {
    static List<String> log = new List<String>();

    static void report() {
        Assert.fail(String.join(log, ' | ') + ' | dml=' + Limits.getDmlStatements() + ' queries=' + Limits.getQueries());
    }

    static void read(String step, EventBus.TriggerContext c) {
        log.add(step + ' retries=' + c.retries + ' lastError=' + c.lastError + ' checkpoint=' + c.getResumeCheckpoint());
    }

    static void set(String replayId) {
        try {
            EventBus.TriggerContext.currentContext().setResumeCheckpoint(replayId);
            log.add('set [' + replayId + '] taken');
        } catch (Exception e) {
            log.add('set [' + replayId + '] ' + e.getTypeName() + ': ' + e.getMessage());
        }
        read('after', EventBus.TriggerContext.currentContext());
    }

    @IsTest
    static void reads() {
        EventBus.TriggerContext c = EventBus.TriggerContext.currentContext();
        log.add('null=' + (c == null) + ' same=' + (c === EventBus.TriggerContext.currentContext()));
        read('fresh', c);
        report();
    }

    @IsTest
    static void setsOne() {
        set('1');
        report();
    }

    @IsTest
    static void setsOthers() {
        set('0');
        set('-1');
        set('999999999');
        set('abc');
        set('');
        set(' ');
        set(null);
        report();
    }

    @IsTest
    static void setsAfterAPublish() {
        EventBus.publish(new Sb_Event2__e(Note__c = 'quiet'));
        set('1');
        report();
    }

    @IsTest
    static void keepsTheObject() {
        EventBus.TriggerContext c = EventBus.TriggerContext.currentContext();
        set('5');
        read('held', c);
        report();
    }
}
