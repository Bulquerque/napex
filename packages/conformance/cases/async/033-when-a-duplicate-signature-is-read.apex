// When the parts of a duplicate signature are read, the bytes of text outside ASCII, and the text of a signature.
void enqueue(String label, AsyncOptions options) {
    try {
        System.enqueueJob(new Sb_SignedJob(), options);
        System.debug(label + ' accepted');
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName());
    }
}
AsyncOptions options(System.QueueableDuplicateSignature signature) {
    AsyncOptions o = new AsyncOptions();
    o.DuplicateSignature = signature;
    return o;
}
System.QueueableDuplicateSignature.Builder b = QueueableDuplicateSignature.Builder().addString('Sb33a');
AsyncOptions built = options(b.build());
b.addString('b');
enqueue('built before a part was added', built);
enqueue('the first part alone', options(QueueableDuplicateSignature.Builder().addString('Sb33a').build()));
enqueue('both parts', options(QueueableDuplicateSignature.Builder().addString('Sb33ab').build()));
System.QueueableDuplicateSignature.Builder c = QueueableDuplicateSignature.Builder().addString('Sb33c');
AsyncOptions held = options(c.build());
enqueue('held first', held);
c.addString('d');
enqueue('held again', held);
enqueue('two letters outside ascii', options(QueueableDuplicateSignature.Builder().addString('éé').build()));
enqueue('their utf8 bytes as an integer', options(QueueableDuplicateSignature.Builder().addInteger(-1012284503).build()));
enqueue('their utf16 bytes as an integer', options(QueueableDuplicateSignature.Builder().addInteger(15270121).build()));
System.QueueableDuplicateSignature shown = QueueableDuplicateSignature.Builder().addString('Sb33').addInteger(5).build();
System.debug(shown.toString());
System.debug(shown);
System.debug(QueueableDuplicateSignature.Builder().build().toString());
