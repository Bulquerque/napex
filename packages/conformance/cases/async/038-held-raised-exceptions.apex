// Whether a queueable reads from exceptions the platform raised what was read of them before they were queued; one that reads something else is printed whole.
delete [SELECT Id FROM Account WHERE Name IN ('Sb_Carried kinds', 'Sb_Carried before')];
List<Exception> held = new List<Exception>();
try {
    Integer picked = new List<Integer>()[1];
} catch (Exception e) {
    held.add(e);
}
try {
    String nothing;
    nothing.length();
} catch (Exception e) {
    held.add(e);
}
try {
    Integer.valueOf('x');
} catch (Exception e) {
    held.add(e);
}
try {
    Object text = 'x';
    Integer whole = (Integer) text;
} catch (Exception e) {
    held.add(e);
}
try {
    JSON.deserializeUntyped('{');
} catch (Exception e) {
    held.add(e);
}
try {
    Id.valueOf('x');
} catch (Exception e) {
    held.add(e);
}
try {
    SObject me = [SELECT Id FROM User LIMIT 1];
    me.get('Username');
} catch (Exception e) {
    held.add(e);
}
try {
    new List<Integer>().iterator().next();
} catch (Exception e) {
    held.add(e);
}
try {
    new XmlStreamWriter().writeEndElement();
} catch (Exception e) {
    held.add(e);
}
try {
    QueueableDuplicateSignature.Builder().addString('');
} catch (Exception e) {
    held.add(e);
}
try {
    AsyncOptions none = new AsyncOptions();
    none.MaximumQueueableStackDepth = 0;
    System.enqueueJob(new Sb_SignedJob(), none);
} catch (Exception e) {
    held.add(e);
}
try {
    Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
    mail.setSubject('Sb38');
    mail.setPlainTextBody('Sb38');
    Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{ mail });
} catch (Exception e) {
    held.add(e);
}
try {
    Messaging.sendEmail((List<Messaging.SingleEmailMessage>) null);
} catch (Exception e) {
    held.add(e);
}
try {
    new RestRequest().addHeader(null, 'x');
} catch (Exception e) {
    held.add(e);
}
try {
    Formula.builder().withType(Account.class).withReturnType(formulaeval.FormulaReturnType.STRING).withFormula('NoSuchField').build();
} catch (Exception e) {
    held.add(e);
}
List<String> before = new List<String>();
for (Exception e : held) {
    before.add(Sb_CarriedKinds.describe(e));
}
insert new Account(Name = 'Sb_Carried before', Description = String.join(before, '\n'));
System.enqueueJob(new Sb_CarriedKinds(held));
// next transaction after 60 seconds
List<String> before = [SELECT Description FROM Account WHERE Name = 'Sb_Carried before'].Description.split('\n');
List<String> after = [SELECT Description FROM Account WHERE Name = 'Sb_Carried kinds'].Description.split('\n');
for (Integer i = 0; i < before.size(); i++) {
    System.debug(after[i] == before[i] ? before[i].substringBefore('|') + ' read the same' : after[i]);
}
delete [SELECT Id FROM Account WHERE Name IN ('Sb_Carried kinds', 'Sb_Carried before')];
