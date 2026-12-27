public class Sb_RetryBatch implements Database.Batchable<SObject> {
    String name;

    public Sb_RetryBatch(String name) {
        this.name = name;
    }

    public Iterable<SObject> start(Database.BatchableContext context) {
        return new List<SObject>{ new Account(Name = name) };
    }

    public void execute(Database.BatchableContext context, List<SObject> scope) {
        insert new Account(Name = name);
    }

    public void finish(Database.BatchableContext context) {
    }
}
