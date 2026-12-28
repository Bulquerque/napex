public class Sb_CalloutLimitAllowedBatch implements Database.Batchable<Integer>, Database.AllowsCallouts {
    public Iterable<Integer> start(Database.BatchableContext ctx) {
        Sb_CalloutLimit.read('allowed batch start');
        return new List<Integer>{ 1 };
    }
    public void execute(Database.BatchableContext ctx, List<Integer> scope) {
        Sb_CalloutLimit.read('allowed batch execute');
    }
    public void finish(Database.BatchableContext ctx) {
        Sb_CalloutLimit.read('allowed batch finish');
    }
}
