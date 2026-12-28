public class Sb_CarriedJob implements Queueable {
    Map<String, Exception> held;
    Exception again;

    public Sb_CarriedJob(Map<String, Exception> held) {
        this.held = held;
        this.again = held.get('custom thrown');
    }

    public void execute(QueueableContext context) {
        List<Account> rows = new List<Account>();
        for (String key : held.keySet()) {
            rows.add(new Account(Name = 'Sb_Carried ' + key, Description = Sb_Carried.describe(held.get(key))));
        }
        List<String> lines = new List<String>();
        lines.add('same object ' + (again === held.get('custom thrown')));
        Exception e = held.get('dml raised');
        try {
            Sb_Carried.fail(e);
        } catch (DmlException caught) {
            lines.add('rethrown ' + (caught === e) + '\n' + Sb_Carried.describe(caught));
        }
        Exception own = held.get('custom new');
        own.setMessage('set in the job');
        try {
            own.initCause(new MathException('added'));
            lines.add('initCause taken');
        } catch (Exception x) {
            lines.add(x.getTypeName() + ' ' + x.getMessage());
        }
        try {
            held.get('custom caused').initCause(new MathException('twice'));
            lines.add('second initCause taken');
        } catch (Exception x) {
            lines.add(x.getTypeName() + ' ' + x.getMessage());
        }
        try {
            throw own;
        } catch (Sb_CarriedException caught) {
            lines.add(Sb_Carried.describe(caught));
        }
        rows.add(new Account(Name = 'Sb_Carried then', Description = String.join(lines, '\n')));
        insert rows;
    }
}
