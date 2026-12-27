public class Sb_PassingBatch implements Database.Batchable<SObject> {
    transient String passing = 'set';
    transient Integer counted;
    String kept = 'kept';

    public Sb_PassingBatch() {
        counted = 7;
    }

    public Iterable<SObject> start(Database.BatchableContext context) {
        note('start');
        passing = 'start';
        return new List<SObject>{ new Account(Name = 'Sbpass scope') };
    }

    public void execute(Database.BatchableContext context, List<SObject> scope) {
        note('execute');
        passing = 'execute';
    }

    public void finish(Database.BatchableContext context) {
        note('finish');
    }

    private void note(String step) {
        insert new Account(Name = 'Sbpass batch ' + step, Description = 'passing ' + passing + ' counted ' + counted + ' kept ' + kept);
    }
}
