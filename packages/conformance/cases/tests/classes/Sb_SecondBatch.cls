public class Sb_SecondBatch implements Database.Batchable<Integer> {
    private List<String> inExecute;
    private List<String> inFinish;

    public Sb_SecondBatch(List<String> inFinish) {
        this(new List<String>(), inFinish);
    }

    public Sb_SecondBatch(List<String> inExecute, List<String> inFinish) {
        this.inExecute = inExecute;
        this.inFinish = inFinish;
    }

    public Iterable<Integer> start(Database.BatchableContext ctx) {
        return new List<Integer>{ 1 };
    }

    public void execute(Database.BatchableContext ctx, List<Integer> scope) {
        for (String what : inExecute) Sb_Second.call(what);
    }

    public void finish(Database.BatchableContext ctx) {
        for (String what : inFinish) Sb_Second.call(what);
    }
}
