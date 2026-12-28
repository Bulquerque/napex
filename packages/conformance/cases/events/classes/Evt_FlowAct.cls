// The action of the flows a platform event triggers (Sb_Ev_*). It notes each call in `seen` and in a Task, numbered: the org gives the test's statics back as new after some deliveries, and undoes the rows of others.
public class Evt_FlowAct {
    public static List<String> seen = new List<String>();
    public static String mark = 'unset';

    public class Request {
        @InvocableVariable(required=true)
        public String tag;
        @InvocableVariable
        public String text;
    }

    public class Job implements Queueable {
        public void execute(QueueableContext c) {
            note('job');
        }
    }

    public static void note(String line) {
        seen.add(line);
        String place = String.valueOf([SELECT COUNT() FROM Task WITH SYSTEM_MODE]).leftPad(3, '0');
        insert as system new Task(Subject = place, Description = line);
    }

    public static String context() {
        return 'user=' + UserInfo.getName() + '/' + UserInfo.getUserType() + ' mark=' + mark + ' trigger=' + Trigger.isExecuting + ' dml=' + Limits.getDmlStatements() + '/' + Limits.getDmlRows() + ' queries=' + Limits.getQueries() + '/' + Limits.getLimitQueries() + ' cpu=' + Limits.getLimitCpuTime() + ' async=' + (System.isFuture() || System.isQueueable() || System.isBatch());
    }

    static String tally() {
        return 'queueable=' + Limits.getQueueableJobs() + '/' + Limits.getLimitQueueableJobs() + ' email=' + Limits.getEmailInvocations() + ' callouts=' + Limits.getCallouts() + '/' + Limits.getLimitCallouts() + ' dml=' + Limits.getDmlStatements() + ' queries=' + Limits.getQueries();
    }

    static String callout() {
        try {
            HttpRequest request = new HttpRequest();
            request.setEndpoint('https://example.com');
            request.setMethod('GET');
            return new Http().send(request).getBody();
        } catch (Exception e) {
            return e.getTypeName() + ': ' + e.getMessage();
        }
    }

    @InvocableMethod(label='Evt Flow Act')
    public static void run(List<Request> requests) {
        List<String> texts = new List<String>();
        for (Request r : requests) texts.add(r.text);
        String all = String.join(texts, ',');
        if (requests[0].tag == 'before' && all.contains('callout')) note('callout ' + callout());
        note(requests[0].tag + ' size=' + requests.size() + ' [' + (requests.size() > 10 ? texts[0] + ' to ' + texts[texts.size() - 1] : all) + ']' + (all.contains('context') ? ' ' + context() : ''));
        if (requests[0].tag == 'act' && all.contains('tally')) note('tally ' + tally());
        if (requests[0].tag != 'act') return;
        for (Request r : requests) {
            if (r.text.contains('throw')) throw new IllegalArgumentException('boom ' + r.text);
            if (r.text.contains('retry')) throw new EventBus.RetryableException('again ' + r.text);
            if (r.text.contains('publish')) EventBus.publish(new Sb_Flow_Event__e(Note__c = 'main second'));
            if (r.text.contains('job')) System.enqueueJob(new Job());
            if (r.text.contains('mark')) mark = 'by flow';
        }
    }
}
