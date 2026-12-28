public class Sb_CarryJob implements Queueable, Database.AllowsCallouts {
    public void execute(QueueableContext qc) {
        System.attachFinalizer(new Fin());
        Sb_Carry.callout('queueable');
        Sb_Carry.write();
        Sb_Carry.query();
        List<List<SObject>> found = [FIND 'sbcarry' RETURNING Account(Id)];
        EventBus.publish(new Sb_Imm__e(Note__c = 'sbcarry'));
        Database.Cursor cursor = Database.getCursor('SELECT Id FROM Account');
        Sb_Carry.enqueue('queueable');
        Messaging.SingleEmailMessage m = new Messaging.SingleEmailMessage();
        m.setToAddresses(new List<String>{ 'a@example.invalid' });
        m.setSubject('Sandbar');
        m.setPlainTextBody('x');
        m.setSaveAsActivity(false);
        Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{ m });
        Sb_Carry.read('queueable');
    }

    public class Fin implements Finalizer {
        public void execute(FinalizerContext ctx) {
            Sb_Carry.read('finalizer');
            Sb_Carry.write();
            Sb_Carry.query();
            Sb_Carry.enqueue('finalizer first');
            Sb_Carry.read('finalizer after');
        }
    }
}
