public class Sb_KeepJob implements Queueable {
    transient Object passing;
    transient String text = 'set';
    String kept = 'kept';

    public Sb_KeepJob() {
        passing = Database.insert(new Account(), false).getErrors()[0];
    }

    public void execute(QueueableContext context) {
        insert new Account(Name = 'Sb_Keep job', Description = 'passing ' + (passing != null) + ' text ' + text + ' kept ' + kept);
    }
}
