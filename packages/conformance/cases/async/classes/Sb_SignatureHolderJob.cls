public class Sb_SignatureHolderJob implements Queueable {
    AsyncOptions options;
    System.QueueableDuplicateSignature.Builder builder;
    System.QueueableDuplicateSignature signature;

    public Sb_SignatureHolderJob(AsyncOptions options, System.QueueableDuplicateSignature.Builder builder, System.QueueableDuplicateSignature signature) {
        this.options = options;
        this.builder = builder;
        this.signature = signature;
    }

    public void execute(QueueableContext context) {
        String text;
        try {
            text = options.DuplicateSignature + ' | ' + signature + ' | ' + builder;
            builder.addString('after');
            text += ' | ' + signature + ' | ' + options.DuplicateSignature;
            System.enqueueJob(new Sb_SignedJob(), options);
            text += ' | enqueued';
        } catch (Exception e) {
            text += ' | ' + e.getTypeName() + ' ' + e.getMessage();
        }
        insert new Account(Name = 'Sb_SignatureHolder', Description = text);
    }
}
