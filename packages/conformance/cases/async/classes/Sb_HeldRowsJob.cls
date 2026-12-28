public class Sb_HeldRowsJob implements Queueable {
    Exception held;
    String ask;

    public Sb_HeldRowsJob(Exception held, String ask) {
        this.held = held;
        this.ask = ask;
    }

    public static String answer(Exception e, String ask) {
        DmlException dml = (DmlException) e;
        try {
            if (ask == 'num') return 'num ' + dml.getNumDml();
            if (ask == 'index') return 'index ' + dml.getDmlIndex(0);
            if (ask == 'id') return 'id ' + dml.getDmlId(0);
            if (ask == 'message') return 'message ' + dml.getDmlMessage(0);
            if (ask == 'code') return 'code ' + dml.getDmlStatusCode(0);
            if (ask == 'type') return 'type ' + dml.getDmlType(0);
            return 'fields ' + dml.getDmlFieldNames(0);
        } catch (Exception x) {
            return ask + ' caught ' + x.getTypeName() + ' ' + x.getMessage();
        }
    }

    public void execute(QueueableContext context) {
        String text = answer(held, ask);
        insert new Account(Name = 'Sb_HeldRows ' + context.getJobId(), Description = text);
    }
}
