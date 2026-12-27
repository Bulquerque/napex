public with sharing class Sb_Run218Queue implements Queueable {
    private String name;
    private Boolean removing;
    public Sb_Run218Queue(String name, Boolean removing) {
        this.name = name;
        this.removing = removing;
    }
    public void execute(QueueableContext context) {
        if (removing) {
            Sb_Run218Writes.remove(name);
        } else {
            Sb_Run218Writes.write(name);
        }
    }
}
