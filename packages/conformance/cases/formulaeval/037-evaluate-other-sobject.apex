// evaluate with a record of another object than the formula was built over, by SObjectType and by class
SObject[] records = new SObject[] {
    new Account(Name = 'Acme', Description = 'Big'),
    new Contact(LastName = 'x', Description = 'Big'),
    new Opportunity(Name = 'Deal', Description = 'Big'),
    new Opportunity(Name = 'Deal'),
    new Sb_Parent__c(Name = 'P'),
    new Lead(LastName = 'x')
};
String[] formulas = new String[] { 'Name', 'Name & "-" & Description', 'AccountNumber' };
for (String f : formulas) {
    for (Integer i = 0; i < 2; i++) {
        FormulaEval.FormulaBuilder b = Formula.builder().withReturnType(FormulaEval.FormulaReturnType.STRING).withFormula(f);
        b = i == 0 ? b.withType(Account.SObjectType) : b.withType(Account.class);
        FormulaEval.FormulaInstance fx = b.build();
        for (SObject r : records) {
            try {
                System.debug(f + ' of ' + r.getSObjectType() + ': ' + fx.evaluate(r));
            } catch (Exception e) {
                System.debug(f + ' of ' + r.getSObjectType() + ': ' + e.getTypeName() + ': ' + e.getMessage());
            }
        }
    }
}
FormulaEval.FormulaInstance blank = Formula.builder()
    .withType(Account.SObjectType)
    .withReturnType(FormulaEval.FormulaReturnType.BOOLEAN)
    .withFormula('ISBLANK(Name) && ISBLANK(NumberOfEmployees)')
    .build();
System.debug('blank ' + blank.evaluate(new Contact(LastName = 'x')));
FormulaEval.FormulaInstance sum = Formula.builder()
    .withType(Account.SObjectType)
    .withReturnType(FormulaEval.FormulaReturnType.INTEGER)
    .withFormula('NumberOfEmployees + 1')
    .build();
System.debug('sum of Contact ' + sum.evaluate(new Contact(LastName = 'x')));
System.debug('sum of empty Account ' + sum.evaluate(new Account()));
