public class Sb_PlaceBatch implements Database.Batchable<SObject> {
    public Iterable<SObject> start(Database.BatchableContext ctx) {
        return new List<SObject>{ new Account(Name = 'Sbffj') };
    }
    public void execute(Database.BatchableContext ctx, List<SObject> scope) {
        insert new Sb_Place__c();
        Sb_PlaceFuture.log.add('batch inserted');
    }
    public void finish(Database.BatchableContext ctx) {
        Sb_PlaceFuture.log.add('finish');
    }
}
