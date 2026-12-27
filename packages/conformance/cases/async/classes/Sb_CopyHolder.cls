public class Sb_CopyHolder implements Queueable {
    Object value;

    public Sb_CopyHolder(Object value) {
        this.value = value;
    }

    public void execute(QueueableContext context) {
    }
}
