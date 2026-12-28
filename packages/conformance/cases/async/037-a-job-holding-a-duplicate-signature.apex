// What a job holds of a duplicate signature and its builder: a copy taken at the enqueue.
delete [SELECT Id FROM Account WHERE Name = 'Sb_SignatureHolder'];
System.QueueableDuplicateSignature.Builder builder = QueueableDuplicateSignature.Builder().addString('Sb37').addInteger(1);
AsyncOptions options = new AsyncOptions();
options.DuplicateSignature = builder.build();
System.enqueueJob(new Sb_SignatureHolderJob(options, builder, options.DuplicateSignature), options);
builder.addString('later');
System.debug(options.DuplicateSignature);
// next transaction after 20 seconds
System.debug([SELECT Description FROM Account WHERE Name = 'Sb_SignatureHolder'].Description);
delete [SELECT Id FROM Account WHERE Name = 'Sb_SignatureHolder'];
