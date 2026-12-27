public class Sb_CopyQueueable implements Queueable {
    Sb_CopyValues values;

    public Sb_CopyQueueable(Sb_CopyValues values) {
        this.values = values;
    }

    public void execute(QueueableContext context) {
        String text;
        try {
            text = String.join(values.show(), '\n');
        } catch (Exception e) {
            text = e.getTypeName() + ' ' + e.getMessage();
        }
        insert new Account(Name = 'Sb_Copy queueable', Description = text);
        Integer count = Database.countQuery('SELECT COUNT() FROM Account WHERE Name = \'Sb_CopyNone\'', values.system_x);
        insert new Account(Name = 'Sb_Copy queueable system', Description = 'system count ' + count);
    }
}
