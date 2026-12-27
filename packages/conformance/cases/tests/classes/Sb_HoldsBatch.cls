public class Sb_HoldsBatch implements Database.Batchable<SObject>, Schedulable {
    Object held;

    public Sb_HoldsBatch() {
        held = Database.insert(new Account(), false).getErrors()[0];
    }

    public Iterable<SObject> start(Database.BatchableContext context) {
        return new List<SObject>{ new Account(Name = 'Sbhold scope') };
    }

    public void execute(Database.BatchableContext context, List<SObject> scope) {
        insert new Account(Name = 'Sbhold execute ' + (held != null));
    }

    public void finish(Database.BatchableContext context) {
    }

    public void execute(SchedulableContext context) {
        insert new Account(Name = 'Sbhold scheduled ' + (held != null));
    }
}
