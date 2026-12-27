// The subscriber of case tests/Tst_SvRetrySubscriber. The note of an event, `sbre <kind>`, says what its delivery does.
public class Sb_Retry {
    public class AgainException extends EventBus.RetryableException {}

    public class Job implements Queueable {
        String name;

        public Job(String name) {
            this.name = name;
        }

        public void execute(QueueableContext context) {
            insert new Account(Name = name);
        }
    }

    public class Done implements EventBus.EventPublishSuccessCallback {
        public void onSuccess(EventBus.SuccessResult result) {
            seen.add('callback events=' + result.getEventUuids().size());
        }
    }

    public class Sched implements Schedulable {
        String name;

        public Sched(String name) {
            this.name = name;
        }

        public void execute(SchedulableContext context) {
            insert new Account(Name = name);
        }
    }

    public static List<String> seen = new List<String>();

    @future
    public static void later(Integer retries) {
        insert new Account(Name = 'Sbre future ' + retries);
    }

    public static void run(List<Sb_Event2__e> events) {
        EventBus.TriggerContext context = EventBus.TriggerContext.currentContext();
        List<String> kinds = new List<String>();
        List<String> replays = new List<String>();
        for (Sb_Event2__e e : events) {
            kinds.add(e.Note__c.substringAfter('sbre '));
            replays.add(e.ReplayId);
        }
        seen.add('run [' + String.join(kinds, ',') + '] replay [' + String.join(replays, ',') + '] retries=' + context.retries + ' lastError=' + context.lastError
            + ' dml=' + Limits.getDmlStatements() + ' queries=' + Limits.getQueries());
        insert new Account(Name = 'Sbre ' + seen.size() + ' ' + String.join(kinds, ','));
        if (kinds.contains('publish') && context.retries == 0) EventBus.publish(new Sb_Event2__e(Note__c = 'sbre published'));
        if (kinds.contains('job')) {
            System.enqueueJob(new Job('Sbre job ' + context.retries));
            if (context.retries == 0) throw new EventBus.RetryableException('job');
        }
        if (kinds.contains('nulled') && context.retries < 1) throw new EventBus.RetryableException((String) null);
        if (kinds.contains('future')) {
            later(context.retries);
            if (context.retries == 0) throw new EventBus.RetryableException('future');
        }
        if (kinds.contains('callback') && context.retries == 0) {
            EventBus.publishWithAccessLevel(new Sb_Event2__e(Note__c = 'sbre called'), new Done(), AccessLevel.SYSTEM_MODE);
            throw new EventBus.RetryableException('callback');
        }
        if (kinds.contains('batch') && context.retries == 0) {
            Database.executeBatch(new Sb_RetryBatch('Sbre batch ran'));
            throw new EventBus.RetryableException('batch');
        }
        if (kinds.contains('sched') && context.retries == 0) {
            System.schedule('Sbre sched', '0 0 0 1 1 ? 2035', new Sched('Sbre sched ran'));
            throw new EventBus.RetryableException('sched');
        }
        if (kinds.contains('delayed') && context.retries == 0) {
            System.scheduleBatch(new Sb_RetryBatch('Sbre delayed ran'), 'Sbre delayed', 60);
            throw new EventBus.RetryableException('delayed');
        }
        if (kinds.contains('sub') && context.retries < 1) throw new AgainException();
        if (kinds.contains('both') && context.retries < 1) throw new EventBus.RetryableException('first of both');
        if (kinds.contains('always')) throw new EventBus.RetryableException('always ' + context.retries);
        if ((kinds.contains('once') || kinds.contains('publish')) && context.retries < 1) throw new EventBus.RetryableException('once');
        if (kinds.contains('twice') && context.retries < 2) throw new EventBus.RetryableException();
        if (kinds.contains('thenfail')) {
            if (context.retries == 0) throw new EventBus.RetryableException('first');
            Integer x = 1 / 0;
        }
    }
}
