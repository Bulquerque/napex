// The bytes and text a duplicate signature has of a text outside the Basic Multilingual Plane, whole and as a lone surrogate.
String pair = '😀';
System.debug(pair.length());
for (String text : new List<String>{ 'a' + pair + 'b', pair.substring(0, 1), pair.substring(1, 2), 'a' + pair.substring(0, 1) + 'b' }) {
    System.QueueableDuplicateSignature.Builder builder = QueueableDuplicateSignature.Builder().addString(text);
    System.debug(builder);
    System.debug(builder.build());
    String shown = String.valueOf(builder.build());
    System.debug(shown.length() + ' ' + shown.contains(text) + ' ' + String.valueOf(builder).contains(text));
}
void enqueue(String text) {
    AsyncOptions options = new AsyncOptions();
    options.DuplicateSignature = QueueableDuplicateSignature.Builder().addString(text).build();
    try {
        System.enqueueJob(new Sb_SignedJob(), options);
        System.debug('enqueued');
    } catch (Exception e) {
        System.debug(e.getTypeName() + ' ' + e.getMessage());
    }
}
enqueue(pair.substring(0, 1));
enqueue(pair.substring(1, 2));
enqueue('?');
enqueue(pair);
