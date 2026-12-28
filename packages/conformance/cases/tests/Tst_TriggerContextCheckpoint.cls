// EventBus.TriggerContext.setResumeCheckpoint in a platform event trigger. Observations are reported through Assert.fail.
@IsTest
private class Tst_TriggerContextCheckpoint {
    static void publish(List<String> kinds) {
        List<Sb_Event2__e> events = new List<Sb_Event2__e>();
        for (String kind : kinds) events.add(new Sb_Event2__e(Note__c = 'sbck ' + kind));
        EventBus.publish(events);
    }

    static void deliver(Integer times) {
        for (Integer i = 1; i <= times; i++) {
            try {
                Test.getEventBus().deliver();
            } catch (Exception e) {
                Sb_Checkpoint.seen.add('deliver caught ' + e.getTypeName() + ' ' + e.getMessage());
            }
            Sb_Checkpoint.seen.add('delivery ' + i + ' rows ' + [SELECT COUNT() FROM Account WHERE Name LIKE 'Sbck%']);
        }
    }

    static void report() {
        for (EventBusSubscriber s : [SELECT Name, Retries, LastError, Status FROM EventBusSubscriber WHERE Topic = 'Sb_Event2__e' AND Type = 'ApexTrigger' AND Name = 'Sb_CheckpointTrg']) {
            Sb_Checkpoint.seen.add(s.Name + ' retries=' + s.Retries + ' lastError=' + s.LastError + ' status=' + s.Status);
        }
        Assert.fail(String.join(Sb_Checkpoint.seen, ' | '));
    }

    @IsTest
    static void resumesAfterTheFirst() {
        publish(new List<String>{ 'first', 'b', 'c' });
        deliver(3);
        report();
    }

    @IsTest
    static void checkpointsTheLast() {
        publish(new List<String>{ 'last', 'b', 'c' });
        deliver(2);
        report();
    }

    @IsTest
    static void invalidReplayIds() {
        publish(new List<String>{ 'invalid' });
        deliver(2);
        report();
    }

    @IsTest
    static void checkpointThenThrows() {
        publish(new List<String>{ 'throws', 'b', 'c' });
        deliver(3);
        report();
    }

    @IsTest
    static void checkpointThenAsks() {
        publish(new List<String>{ 'asks', 'b', 'c' });
        deliver(3);
        report();
    }

    @IsTest
    static void retriesThenCheckpoints() {
        publish(new List<String>{ 'retried', 'b', 'c' });
        deliver(4);
        report();
    }

    @IsTest
    static void publishedWhileResuming() {
        publish(new List<String>{ 'first', 'b' });
        deliver(1);
        publish(new List<String>{ 'later' });
        deliver(2);
        report();
    }

    @IsTest
    static void outsideAfterACheckpoint() {
        publish(new List<String>{ 'first', 'b', 'c' });
        deliver(1);
        EventBus.TriggerContext c = EventBus.TriggerContext.currentContext();
        Sb_Checkpoint.seen.add('outside retries=' + c.retries + ' lastError=' + c.lastError + ' checkpoint=' + c.getResumeCheckpoint());
        report();
    }

    @IsTest
    static void setsTwice() {
        publish(new List<String>{ 'twice', 'b', 'c' });
        deliver(3);
        report();
    }

    @IsTest
    static void resumesAtStopTest() {
        Test.startTest();
        publish(new List<String>{ 'first', 'b', 'c' });
        Test.stopTest();
        Sb_Checkpoint.seen.add('stopped rows ' + [SELECT COUNT() FROM Account WHERE Name LIKE 'Sbck%']);
        deliver(2);
        report();
    }
}
