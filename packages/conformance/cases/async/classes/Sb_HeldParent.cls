public class Sb_HeldParent implements Queueable {
    String mode;

    public Sb_HeldParent(String mode) {
        this.mode = mode;
    }

    public void execute(QueueableContext ctx) {
        System.attachFinalizer(new Sb_HeldFinalizer(mode, ctx));
        if (mode == 'custom') {
            throw new Sb_HeldException('boom', new MathException());
        }
        if (mode == 'system') {
            Integer x = 1 / 0;
        }
    }
}
