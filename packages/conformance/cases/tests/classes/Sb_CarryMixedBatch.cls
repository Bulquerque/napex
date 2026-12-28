public class Sb_CarryMixedBatch implements Database.Batchable<Integer> {
    public Iterable<Integer> start(Database.BatchableContext ctx) {
        Sb_Carry.write();
        return new List<Integer>{ 1 };
    }

    public void execute(Database.BatchableContext ctx, List<Integer> scope) {
        Sb_CarryMixed.setupWrite('execute');
    }

    public void finish(Database.BatchableContext ctx) {
        Sb_Carry.write();
        Sb_Carry.log.add('finish wrote');
    }
}
