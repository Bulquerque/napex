public class Sb_Second {
    public static void call(String what) {
        try {
            if (what == 'queueable') {
                System.enqueueJob(new Sb_Carry.Quiet());
            } else if (what == 'future') {
                later();
            } else if (what == 'batch') {
                Database.executeBatch(new Sb_SecondBatch(new List<String>()));
            } else {
                System.schedule('Sb second ' + Math.random(), '0 0 0 1 1 ? 2099', new Sb_PlaceSchedule());
            }
            Sb_Carry.log.add(what + ' async ' + Limits.getAsyncCalls() + '/' + Limits.getLimitAsyncCalls());
        } catch (Exception e) {
            Sb_Carry.log.add(what + ' ' + e.getTypeName() + ' ' + e.getMessage());
        }
    }

    @future
    static void later() {
    }

    public class Job implements Queueable {
        private List<String> calls;

        public Job(List<String> calls) {
            this.calls = calls;
        }

        public void execute(QueueableContext qc) {
            System.attachFinalizer(new Fin(calls));
        }
    }

    public class Fin implements Finalizer {
        private List<String> calls;

        public Fin(List<String> calls) {
            this.calls = calls;
        }

        public void execute(FinalizerContext ctx) {
            for (String what : calls) call(what);
        }
    }
}
