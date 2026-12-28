// What a queueable reads from each kind of exception that was constructed and queued with it.
delete [SELECT Id FROM Account WHERE Name = 'Sb_Carried kinds'];
List<Exception> held = new List<Exception>();
held.add(new AssertException('a AssertException'));
held.add(new SecurityException('a SecurityException'));
held.add(new AsyncException('a AsyncException'));
held.add(new CalloutException('a CalloutException'));
held.add(new DuplicateMessageException('a DuplicateMessageException'));
held.add(new EmailException('a EmailException'));
held.add(new EmailTemplateRenderException('a EmailTemplateRenderException'));
held.add(new FlowException('a FlowException'));
held.add(new FormulaValidationException('a FormulaValidationException'));
held.add(new IllegalArgumentException('a IllegalArgumentException'));
held.add(new InvalidHeaderException('a InvalidHeaderException'));
held.add(new JSONException('a JSONException'));
held.add(new LimitException('a LimitException'));
held.add(new ListException('a ListException'));
held.add(new MathException('a MathException'));
held.add(new NoSuchElementException('a NoSuchElementException'));
held.add(new SearchException('a SearchException'));
held.add(new SObjectException('a SObjectException'));
held.add(new RequiredFeatureMissingException('a RequiredFeatureMissingException'));
held.add(new StringException('a StringException'));
held.add(new TypeException('a TypeException'));
held.add(new UnexpectedException('a UnexpectedException'));
held.add(new XmlException('a XmlException'));
held.add(new QueryException('a QueryException'));
held.add(new DmlException('a DmlException'));
held.add(new NullPointerException());
held.add(new eventbus.RetryableException('a RetryableException'));
held.add(new Sb_CarriedKinds.DerivedException('a Derived'));
for (Integer i = 0; i < held.size(); i++) {
    System.debug(Sb_CarriedKinds.describe(held[i]));
}
System.enqueueJob(new Sb_CarriedKinds(held));
// next transaction after 60 seconds
for (Account a : [SELECT Description FROM Account WHERE Name = 'Sb_Carried kinds']) {
    for (String line : a.Description.split('\n')) {
        System.debug(line);
    }
}
delete [SELECT Id FROM Account WHERE Name = 'Sb_Carried kinds'];
