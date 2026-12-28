// Which unlike parts join into the same duplicate signature.
void twice(String label, System.QueueableDuplicateSignature one, System.QueueableDuplicateSignature two) {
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
twice('split integer', QueueableDuplicateSignature.Builder().addInteger(32).addInteger(1).build(), QueueableDuplicateSignature.Builder().addInteger(321).build());
twice('repeated integer', QueueableDuplicateSignature.Builder().addInteger(33).addInteger(33).build(), QueueableDuplicateSignature.Builder().addInteger(33).build());
twice('strings around an integer', QueueableDuplicateSignature.Builder().addString('Sb32a').addInteger(5).addString('b').build(), QueueableDuplicateSignature.Builder().addString('Sb32ab').addInteger(5).build());
twice('strings before an integer', QueueableDuplicateSignature.Builder().addString('Sb32c').addString('d').addInteger(5).build(), QueueableDuplicateSignature.Builder().addString('Sb32cd').addInteger(5).build());
twice('integer as big endian text', QueueableDuplicateSignature.Builder().addInteger(1094861636).build(), QueueableDuplicateSignature.Builder().addString('ABCD').build());
twice('integer as little endian text', QueueableDuplicateSignature.Builder().addInteger(1162233672).build(), QueueableDuplicateSignature.Builder().addString('HGFE').build());
twice('id and its 15 characters', QueueableDuplicateSignature.Builder().addId(user).build(), QueueableDuplicateSignature.Builder().addString(user.left(15)).build());
twice('id from 15 characters', QueueableDuplicateSignature.Builder().addId(user).addInteger(32).build(), QueueableDuplicateSignature.Builder().addId(Id.valueOf(user.left(15))).addInteger(32).build());
twice('two ids swapped', QueueableDuplicateSignature.Builder().addId(user).addId(UserInfo.getOrganizationId()).build(), QueueableDuplicateSignature.Builder().addId(UserInfo.getOrganizationId()).addId(user).build());
twice('id then string', QueueableDuplicateSignature.Builder().addId(user).addString('x').build(), QueueableDuplicateSignature.Builder().addString('x').addId(user).build());
