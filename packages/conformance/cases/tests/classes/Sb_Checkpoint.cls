// The subscriber of case tests/Tst_TriggerContextCheckpoint. The note of the first event, `sbck <kind>`, says what its delivery does.
public class Sb_Checkpoint {
    public static List<String> seen = new List<String>();

    static void set(String replayId) {
        EventBus.TriggerContext context = EventBus.TriggerContext.currentContext();
        try {
            context.setResumeCheckpoint(replayId);
            seen.add('set [' + replayId + '] taken, checkpoint=' + context.getResumeCheckpoint() + ' other=' + EventBus.TriggerContext.currentContext().getResumeCheckpoint());
        } catch (Exception e) {
            seen.add('set [' + replayId + '] ' + e.getTypeName() + ': ' + e.getMessage() + ', checkpoint=' + context.getResumeCheckpoint());
        }
    }

    public static void run(List<Sb_Event2__e> events) {
        EventBus.TriggerContext context = EventBus.TriggerContext.currentContext();
        List<String> kinds = new List<String>();
        List<String> replays = new List<String>();
        for (Sb_Event2__e e : events) {
            kinds.add(e.Note__c.substringAfter('sbck '));
            replays.add(e.ReplayId);
        }
        String kind = kinds[0];
        seen.add('run [' + String.join(kinds, ',') + '] replay [' + String.join(replays, ',') + '] retries=' + context.retries + ' lastError=' + context.lastError + ' checkpoint=' + context.getResumeCheckpoint());
        insert new Account(Name = 'Sbck ' + seen.size());
        if (kind == 'first') set(events[0].ReplayId);
        if (kind == 'last') set(events[events.size() - 1].ReplayId);
        if (kind == 'invalid') {
            set('999999999');
            set('abc');
            set('');
            set(null);
            context.setResumeCheckpoint('999999999');
        }
        if (kind == 'throws') {
            set(events[0].ReplayId);
            Integer x = 1 / 0;
        }
        if (kind == 'asks' && context.retries == 0) {
            set(events[0].ReplayId);
            throw new EventBus.RetryableException('asks');
        }
        if (kind == 'twice' && events.size() == 3) {
            set(events[1].ReplayId);
            set(events[0].ReplayId);
            set('999999999');
        }
        if (kind == 'b' && events.size() == 2) set('1');
        if (kind == 'retried') {
            if (context.retries == 0) throw new EventBus.RetryableException('retried');
            set(events[0].ReplayId);
        }
    }
}
