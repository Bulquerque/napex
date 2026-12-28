// What a part of a duplicate signature refuses, and which parts make the same signature.
String nothing = null;
Id noId = null;
Integer noNumber = null;
try {
    QueueableDuplicateSignature.Builder().addString(nothing);
    System.debug('string accepted');
} catch (Exception e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
}
try {
    QueueableDuplicateSignature.Builder().addId(noId);
    System.debug('id accepted');
} catch (Exception e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
}
try {
    QueueableDuplicateSignature.Builder().addInteger(noNumber);
    System.debug('integer accepted');
} catch (Exception e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
}
void twice(String label, QueueableDuplicateSignature one, QueueableDuplicateSignature two) {
    try {
        AsyncOptions a = new AsyncOptions();
        a.DuplicateSignature = one;
        System.enqueueJob(new Sb_SignedJob(), a);
        AsyncOptions b = new AsyncOptions();
        b.DuplicateSignature = two;
        System.enqueueJob(new Sb_SignedJob(), b);
        System.debug(label + ' accepted');
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName() + ' ' + e.getMessage());
    }
}
String user = UserInfo.getUserId();
twice('integer and string', QueueableDuplicateSignature.Builder().addInteger(31).build(), QueueableDuplicateSignature.Builder().addString('31').build());
twice('id and string', QueueableDuplicateSignature.Builder().addId(user).build(), QueueableDuplicateSignature.Builder().addString(user).build());
twice('split string', QueueableDuplicateSignature.Builder().addString('Sb31a').addString('b').build(), QueueableDuplicateSignature.Builder().addString('Sb31ab').build());
twice('case of a string', QueueableDuplicateSignature.Builder().addString('Sb31Case').build(), QueueableDuplicateSignature.Builder().addString('sb31case').build());
try {
    QueueableDuplicateSignature.Builder().addString('');
    System.debug('empty string accepted');
} catch (Exception e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
}
try {
    twice('no parts', QueueableDuplicateSignature.Builder().build(), QueueableDuplicateSignature.Builder().build());
} catch (Exception e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
}
System.QueueableDuplicateSignature.Builder reused = QueueableDuplicateSignature.Builder().addString('Sb31Reused');
QueueableDuplicateSignature before = reused.build();
QueueableDuplicateSignature after = reused.addString('more').build();
twice('built before and after', before, after);
