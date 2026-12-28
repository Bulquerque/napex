public class Sb_CarryMixed {
    public static void setupWrite(String name) {
        try {
            insert new Group(Name = 'Sb carry');
            Sb_Carry.log.add(name + ' saved');
        } catch (Exception e) {
            Sb_Carry.log.add(name + ' ' + e.getMessage().substringBefore(':'));
        }
    }

    public class Job implements Queueable {
        public void execute(QueueableContext qc) {
            System.attachFinalizer(new Fin());
            Sb_Carry.write();
        }
    }

    public class Fin implements Finalizer {
        public void execute(FinalizerContext ctx) {
            setupWrite('finalizer');
        }
    }
}
