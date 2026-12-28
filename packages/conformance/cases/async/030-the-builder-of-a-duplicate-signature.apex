// The static QueueableDuplicateSignature.Builder(), and the second job of one signature, until the first job has run.
System.QueueableDuplicateSignature.Builder first = QueueableDuplicateSignature.Builder();
System.debug(first == null);
System.debug(first == QueueableDuplicateSignature.Builder());
System.debug(system.queueableduplicatesignature.builder() != null);
Id user = UserInfo.getUserId();
System.QueueableDuplicateSignature.Builder chained = first.addId(user).addInteger(7).addString('Sb_Signed');
System.debug(chained == first);
AsyncOptions options = new AsyncOptions();
options.DuplicateSignature = chained.build();
System.enqueueJob(new Sb_SignedJob(), options);
AsyncOptions constructed = new AsyncOptions();
constructed.DuplicateSignature = new System.QueueableDuplicateSignature.Builder().addId(user).addInteger(7).addString('Sb_Signed').build();
for (AsyncOptions o : new List<AsyncOptions>{ options, constructed }) {
    try {
        System.enqueueJob(new Sb_SignedJob(), o);
        System.debug('accepted');
    } catch (Exception e) {
        System.debug(e.getTypeName());
        System.debug(e.getMessage());
        System.debug(e.getLineNumber());
        System.debug(e.getStackTraceString());
    }
}
System.debug(Limits.getQueueableJobs());
// next transaction after 20 seconds
AsyncOptions again = new AsyncOptions();
again.DuplicateSignature = QueueableDuplicateSignature.Builder().addId(UserInfo.getUserId()).addInteger(7).addString('Sb_Signed').build();
System.enqueueJob(new Sb_SignedJob(), again);
System.debug('accepted after the job ran');
