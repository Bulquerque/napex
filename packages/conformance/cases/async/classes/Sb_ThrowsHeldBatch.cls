public class Sb_ThrowsHeldBatch implements Database.Batchable<SObject> {
    Exception held;

    public Sb_ThrowsHeldBatch(Exception held) {
        this.held = held;
    }

    public List<SObject> start(Database.BatchableContext context) {
        return new List<SObject>{ new Account(Name = 'Sb_ThrowsHeld scope') };
    }

    public void execute(Database.BatchableContext context, List<SObject> scope) {
        throw held;
    }

    public void finish(Database.BatchableContext context) {
        insert new Account(Name = 'Sb_ThrowsHeld finished');
    }
}
