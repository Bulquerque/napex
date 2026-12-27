// withType of a null held in a Type and in a Schema.SObjectType variable
Schema.SObjectType noSObjectType;
Type noType;
for (Integer i = 0; i < 2; i++) {
    FormulaEval.FormulaBuilder b = Formula.builder();
    try {
        if (i == 0) b.withType(noSObjectType);
        else b.withType(noType);
        System.debug('withType took null');
        b.withReturnType(FormulaEval.FormulaReturnType.STRING).withFormula('Name');
        b.build();
        System.debug('built');
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
}
try {
    FormulaEval.FormulaInstance fx = Formula.builder()
        .withType(Account.SObjectType)
        .withType(noSObjectType)
        .withReturnType(FormulaEval.FormulaReturnType.STRING)
        .withFormula('Name')
        .build();
    System.debug('null after a type ' + fx.evaluate(new Account(Name = 'Acme')));
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
