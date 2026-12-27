public class Sb_CopyStateful implements Database.Batchable<Integer>, Database.Stateful {
    Sb_CopyValues values;
    Database.SaveResult later;
    AccessLevel chosen;

    public Sb_CopyStateful(Sb_CopyValues values) {
        this.values = values;
    }

    public Iterable<Integer> start(Database.BatchableContext context) {
        later = values.failed;
        chosen = values.system_x;
        return new List<Integer>{ 1, 2 };
    }

    public void execute(Database.BatchableContext context, List<Integer> scope) {
        note('stateful execute ' + scope[0]);
        later = values.ok;
        chosen = values.user;
    }

    public void finish(Database.BatchableContext context) {
        note('stateful finish');
    }

    private void note(String phase) {
        List<String> lines = new List<String>{
            'later ' + (later == null ? 'null' : String.valueOf(later.isSuccess())) + ' ' + (later === values.ok) + ' ' + (later === values.failed),
            'chosen ' + chosen + ' ' + (chosen === values.user) + ' ' + (chosen === values.system_x)
        };
        lines.addAll(values.show());
        insert new Account(Name = 'Sb_Copy ' + phase, Description = String.join(lines, '\n'));
    }
}
