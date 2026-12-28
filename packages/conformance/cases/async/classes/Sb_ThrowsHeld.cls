public class Sb_ThrowsHeld implements Queueable {
    Exception held;
    Boolean wrapped;

    public Sb_ThrowsHeld(Exception held, Boolean wrapped) {
        this.held = held;
        this.wrapped = wrapped;
    }

    public void execute(QueueableContext context) {
        insert new Account(Name = 'Sb_ThrowsHeld wrote');
        if (wrapped) throw new Sb_CarriedException('wrapping', held);
        throw held;
    }
}
