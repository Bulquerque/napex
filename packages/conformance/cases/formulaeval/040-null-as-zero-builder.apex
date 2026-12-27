// treatNumericNullAsZero: null, called twice, after build(), referenced fields, templates and another SObject
class Sb_Zero {
    FormulaEval.FormulaBuilder builder(String text) {
        return Formula.builder().withType(Account.class).withReturnType(FormulaEval.FormulaReturnType.BOOLEAN).withFormula(text);
    }
}
Sb_Zero z = new Sb_Zero();
Account a = new Account(Name = 'Acme');
System.debug('true then false ' + z.builder('NumberOfEmployees = 0').treatNumericNullAsZero(true).treatNumericNullAsZero(false).build().evaluate(a));
System.debug('false then true ' + z.builder('NumberOfEmployees = 0').treatNumericNullAsZero(false).treatNumericNullAsZero(true).build().evaluate(a));
FormulaEval.FormulaBuilder b = z.builder('NumberOfEmployees = 0').treatNumericNullAsZero(true);
FormulaEval.FormulaInstance first = b.build();
b.treatNumericNullAsZero(false);
FormulaEval.FormulaInstance second = b.build();
System.debug('built before the change ' + first.evaluate(a));
System.debug('built after the change ' + second.evaluate(a));
System.debug('referenced ' + first.getReferencedFields());
System.debug('another sobject ' + first.evaluate(new Contact()));
System.debug('template ' + Formula.builder().withType(Account.class).withReturnType(FormulaEval.FormulaReturnType.STRING).parseAsTemplate(true).treatNumericNullAsZero(true).withFormula('n={!NumberOfEmployees}').build().evaluate(a));
try {
    System.debug('null option ' + z.builder('NumberOfEmployees = 0').treatNumericNullAsZero(null).build().evaluate(a));
} catch (Exception e) {
    System.debug('null option -> ' + e.getTypeName() + ': ' + e.getMessage());
}
