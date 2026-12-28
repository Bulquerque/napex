public class Sb_CarriedKinds implements Queueable {
    public virtual class BaseException extends Exception {}
    public class DerivedException extends BaseException {}

    List<Exception> held;

    public Sb_CarriedKinds(List<Exception> held) {
        this.held = held;
    }

    public void execute(QueueableContext context) {
        List<String> lines = new List<String>();
        for (Integer i = 0; i < held.size(); i++) {
            lines.add(describe(held[i]));
        }
        insert new Account(Name = 'Sb_Carried kinds', Description = String.join(lines, '\n'));
    }

    public static String describe(Exception e) {
        String line;
        try {
            line = String.valueOf(e.getLineNumber());
        } catch (Exception x) {
            line = x.getTypeName();
        }
        return e.getTypeName() + '|' + e.getMessage() + '|' + line + '|' + e.getStackTraceString().replace('\n', ';') + '|' + String.valueOf(e);
    }
}
