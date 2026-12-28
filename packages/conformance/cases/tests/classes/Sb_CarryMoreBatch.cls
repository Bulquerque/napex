public class Sb_CarryMoreBatch implements Database.Batchable<Integer>, Database.AllowsCallouts {
    public Iterable<Integer> start(Database.BatchableContext ctx) {
        List<List<SObject>> found = [FIND 'sbcarry' RETURNING Account(Id)];
        EventBus.publish(new Sb_Imm__e(Note__c = 'sbcarry'));
        Database.setSavepoint();
        return new List<Integer>{ 1 };
    }

    public void execute(Database.BatchableContext ctx, List<Integer> scope) {
        Sb_Carry.read('execute');
        Sb_Carry.callout('execute');
        Database.setSavepoint();
    }

    public void finish(Database.BatchableContext ctx) {
        Sb_Carry.read('finish');
        Sb_Carry.callout('finish');
    }
}
