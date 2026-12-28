public class Sb_CalloutLimitBatch implements Database.Batchable<Integer> {
    public Iterable<Integer> start(Database.BatchableContext ctx) {
        Sb_CalloutLimit.read('batch start');
        return new List<Integer>{ 1 };
    }
    public void execute(Database.BatchableContext ctx, List<Integer> scope) {
        Sb_CalloutLimit.read('batch execute');
    }
    public void finish(Database.BatchableContext ctx) {
        Sb_CalloutLimit.read('batch finish');
    }
}
