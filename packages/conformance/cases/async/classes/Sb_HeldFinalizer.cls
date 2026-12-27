public class Sb_HeldFinalizer implements Finalizer {
    String mode;
    QueueableContext parent;

    public Sb_HeldFinalizer(String mode, QueueableContext parent) {
        this.mode = mode;
        this.parent = parent;
    }

    public void execute(FinalizerContext ctx) {
        List<String> lines = new List<String>();
        try {
            String json = JSON.serialize(ctx);
            lines.add('json ' + json.replace(String.valueOf(ctx.getAsyncApexJobId()), '<job>').replace(ctx.getRequestId(), '<request>'));
        } catch (Exception e) {
            lines.add('json ' + e.getTypeName() + ' ' + e.getMessage());
        }
        try {
            lines.add('accepted ' + (System.enqueueJob(new Sb_HeldHolder(mode, ctx, parent)) != null));
        } catch (Exception e) {
            lines.add('refused ' + e.getTypeName() + ' ' + e.getMessage());
        }
        insert new Account(Name = 'Sb_Held ' + mode + ' 1 finalizer', Description = String.join(lines, '\n'));
    }
}
