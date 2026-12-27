// withType(Schema.SObjectType): a standard and a custom object, against the same formula over the class
Schema.SObjectType[] types = new Schema.SObjectType[] { Account.SObjectType, Schema.getGlobalDescribe().get('account'), new Account().getSObjectType() };
Account acme = new Account(Name = 'Acme', Description = 'Big');
for (Schema.SObjectType t : types) {
    FormulaEval.FormulaInstance fx = Formula.builder()
        .withType(t)
        .withReturnType(FormulaEval.FormulaReturnType.STRING)
        .withFormula('name & "-" & Description & Owner.Username')
        .build();
    System.debug('result ' + fx.evaluate(acme));
    System.debug('referenced ' + fx.getReferencedFields());
    System.debug('other sobject ' + fx.evaluate(new Contact(LastName = 'x')));
    try {
        System.debug(fx.evaluate(null));
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
}
Sb_Formula__c row = new Sb_Formula__c(Amount__c = 3, Rate__c = 2, Note__c = 'N', Parent__r = new Sb_Parent__c(Name = 'P'));
for (Object t : new Object[] { Sb_Formula__c.SObjectType, Sb_Formula__c.class }) {
    FormulaEval.FormulaBuilder b = Formula.builder().withReturnType(FormulaEval.FormulaReturnType.STRING).withFormula('label__c & "/" & note__c & "/" & TEXT(Amount__c * 2) & "/" & Parent__r.Name');
    if (t instanceof Schema.SObjectType) b.withType((Schema.SObjectType) t);
    else b.withType((Type) t);
    FormulaEval.FormulaInstance fx = b.build();
    System.debug('custom ' + fx.evaluate(row));
    System.debug('custom referenced ' + fx.getReferencedFields());
}
String[] formulas = new String[] { 'Bogus', 'Bogus__c', 'Owner.Bogus', 'Parent.Name', 'Name.Bogus', 'NoSuchObject__r.Name', 'IsDeleted' };
for (String f : formulas) {
    for (Integer i = 0; i < 2; i++) {
        FormulaEval.FormulaBuilder b = Formula.builder().withReturnType(FormulaEval.FormulaReturnType.STRING).withFormula(f);
        b = i == 0 ? b.withType(Account.SObjectType) : b.withType(Account.class);
        try {
            b.build();
            System.debug(f + ': built');
        } catch (Exception e) {
            System.debug(f + ': ' + e.getTypeName() + ': ' + e.getMessage());
        }
    }
}
FormulaEval.FormulaInstance last = Formula.builder()
    .withType(Contact.class)
    .withType(Account.SObjectType)
    .withReturnType(FormulaEval.FormulaReturnType.STRING)
    .withFormula('Name')
    .build();
System.debug('last wins ' + last.evaluate(acme));
FormulaEval.FormulaInstance template = Formula.builder()
    .withType(Account.SObjectType)
    .withReturnType(FormulaEval.FormulaReturnType.STRING)
    .parseAsTemplate(true)
    .withFormula('Hello {!Name}')
    .build();
System.debug(template.evaluate(acme));
System.debug(template.getReferencedFields());
