public class Sb_CarryBatch implements Database.Batchable<Integer>, Database.AllowsCallouts {
    public Iterable<Integer> start(Database.BatchableContext ctx) {
        Sb_Carry.read('start');
        Sb_Carry.callout('start');
        Sb_Carry.write();
        Sb_Carry.query();
        Sb_Carry.read('start after');
        return new List<Integer>{ 1 };
    }

    public void execute(Database.BatchableContext ctx, List<Integer> scope) {
        Sb_Carry.read('execute');
        Sb_Carry.callout('execute');
        Sb_Carry.write();
        Sb_Carry.query();
        Sb_Carry.read('execute after');
    }

    public void finish(Database.BatchableContext ctx) {
        Sb_Carry.read('finish');
        Sb_Carry.callout('finish');
        Sb_Carry.write();
        Sb_Carry.enqueue('finish first');
        Sb_Carry.read('finish after');
    }
}
