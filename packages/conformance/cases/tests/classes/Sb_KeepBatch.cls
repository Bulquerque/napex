public class Sb_KeepBatch implements Database.Batchable<SObject>, Database.Stateful {
    String phase;
    String kind;
    Object value;
    transient Object passing;

    public Sb_KeepBatch(String phase, String kind) {
        this.phase = phase;
        this.kind = kind;
    }

    public Iterable<SObject> start(Database.BatchableContext context) {
        note('start');
        keep('start');
        return new List<SObject>{ new Account(Name = 'Sb_Keep scope') };
    }

    public void execute(Database.BatchableContext context, List<SObject> scope) {
        note('execute');
        keep('execute');
    }

    public void finish(Database.BatchableContext context) {
        note('finish');
        keep('finish');
    }

    private void note(String step) {
        insert new Account(Name = 'Sb_Keep ' + step, Description = 'held ' + (value != null) + ' transient ' + (passing != null));
    }

    private void keep(String step) {
        if (step != phase) {
            return;
        }
        if (kind == 'error') {
            value = Database.insert(new Account(), false).getErrors()[0];
        } else if (kind == 'upsert') {
            value = Database.upsert(new Account(Name = 'Sb_Keep upserted'), false);
        } else if (kind == 'delete') {
            Account gone = new Account(Name = 'Sb_Keep gone');
            insert gone;
            value = Database.delete(gone, false);
        } else if (kind == 'transient') {
            passing = Database.insert(new Account(), false).getErrors()[0];
        } else {
            value = new List<Database.Error>();
        }
    }
}
