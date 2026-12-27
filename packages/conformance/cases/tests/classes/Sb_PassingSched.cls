public class Sb_PassingSched implements Schedulable {
    transient String passing = 'set';
    transient Integer counted;
    String kept = 'kept';

    public Sb_PassingSched() {
        counted = 7;
    }

    public void execute(SchedulableContext context) {
        insert new Account(Name = 'Sbpass sched', Description = 'passing ' + passing + ' counted ' + counted + ' kept ' + kept);
    }
}
