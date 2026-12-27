public class Sb_HeldHolder implements Queueable {
    String mode;
    FinalizerContext held;
    QueueableContext parent;
    String jobId;
    String requestId;
    String stack;

    public Sb_HeldHolder(String mode, FinalizerContext held, QueueableContext parent) {
        this.mode = mode;
        this.held = held;
        this.parent = parent;
        this.jobId = held.getAsyncApexJobId();
        this.requestId = held.getRequestId();
        this.stack = held.getException() == null ? null : held.getException().getStackTraceString();
    }

    public void execute(QueueableContext ctx) {
        List<String> lines = new List<String>();
        try {
            lines.add('result ' + held.getResult());
            Exception e = held.getException();
            if (e == null) {
                lines.add('exception null');
            } else {
                lines.add('type ' + e.getTypeName());
                lines.add('message ' + e.getMessage());
                lines.add('line ' + e.getLineNumber());
                lines.add('stack ' + e.getStackTraceString());
                lines.add('same stack ' + (e.getStackTraceString() == stack));
                lines.add('cause ' + (e.getCause() == null ? 'null' : e.getCause().getTypeName()));
                if (e instanceof Sb_HeldException) {
                    lines.add('code ' + ((Sb_HeldException) e).code);
                }
            }
            lines.add('same job ' + (held.getAsyncApexJobId() == jobId));
            lines.add('new job ' + (held.getAsyncApexJobId() == ctx.getJobId()));
            lines.add('same request ' + (held.getRequestId() == requestId));
            lines.add('own request ' + (Request.getCurrent().getRequestId() == requestId));
            lines.add('parent is held job ' + (parent.getJobId() == jobId));
        } catch (Exception thrown) {
            lines.add(thrown.getTypeName() + ' ' + thrown.getMessage());
        }
        insert new Account(Name = 'Sb_Held ' + mode + ' 2 holder', Description = String.join(lines, '\n'));
    }
}
