// treatNumericNullAsZero over an SObject: true, false and never called, over blank number fields
class Sb_Zero {
    String eval(Boolean asZero, FormulaEval.FormulaReturnType kind, String text, Account a) {
        String name = (asZero == null ? 'unset' : String.valueOf(asZero)) + ' ' + text;
        try {
            FormulaEval.FormulaBuilder b = Formula.builder().withType(Account.class).withReturnType(kind).withFormula(text);
            if (asZero != null) {
                b.treatNumericNullAsZero(asZero);
            }
            return name + ' = ' + b.build().evaluate(a);
        } catch (Exception e) {
            return name + ' threw ' + e.getTypeName() + ': ' + e.getMessage();
        }
    }
}
Sb_Zero z = new Sb_Zero();
Account a = new Account(Name = 'Acme');
FormulaEval.FormulaReturnType bool = FormulaEval.FormulaReturnType.BOOLEAN;
FormulaEval.FormulaReturnType dbl = FormulaEval.FormulaReturnType.DOUBLE;
FormulaEval.FormulaReturnType str = FormulaEval.FormulaReturnType.STRING;
for (Boolean asZero : new List<Boolean>{ true, false, null }) {
    System.debug(z.eval(asZero, dbl, 'NumberOfEmployees', a));
    System.debug(z.eval(asZero, FormulaEval.FormulaReturnType.INTEGER, 'NumberOfEmployees', a));
    System.debug(z.eval(asZero, dbl, 'AnnualRevenue + 1', a));
    System.debug(z.eval(asZero, dbl, 'AnnualRevenue * NumberOfEmployees', a));
    System.debug(z.eval(asZero, bool, 'NumberOfEmployees = 0', a));
    System.debug(z.eval(asZero, bool, 'NumberOfEmployees <> 0', a));
    System.debug(z.eval(asZero, bool, 'AnnualRevenue < 1', a));
    System.debug(z.eval(asZero, bool, 'AnnualRevenue >= 0', a));
    System.debug(z.eval(asZero, bool, 'NumberOfEmployees = NULL', a));
    System.debug(z.eval(asZero, bool, 'NumberOfEmployees = AnnualRevenue', a));
    System.debug(z.eval(asZero, bool, 'ISBLANK(NumberOfEmployees)', a));
    System.debug(z.eval(asZero, bool, 'ISNULL(NumberOfEmployees)', a));
    System.debug(z.eval(asZero, dbl, 'BLANKVALUE(NumberOfEmployees, 5)', a));
    System.debug(z.eval(asZero, dbl, 'NULLVALUE(NumberOfEmployees, 5)', a));
    System.debug(z.eval(asZero, str, 'TEXT(NumberOfEmployees)', a));
    System.debug(z.eval(asZero, bool, 'ISBLANK(TEXT(NumberOfEmployees))', a));
    System.debug(z.eval(asZero, str, '"n=" & TEXT(AnnualRevenue)', a));
    System.debug(z.eval(asZero, str, 'CASE(NumberOfEmployees, 0, "zero", "other")', a));
    System.debug(z.eval(asZero, dbl, 'Parent.NumberOfEmployees', a));
    System.debug(z.eval(asZero, dbl, 'Parent.NumberOfEmployees + 1', a));
    System.debug(z.eval(asZero, bool, 'ISBLANK(Parent.NumberOfEmployees)', a));
    System.debug(z.eval(asZero, bool, 'ISBLANK(Site)', a));
    System.debug(z.eval(asZero, str, '"s=" & Site', a));
    System.debug(z.eval(asZero, dbl, 'LEN(Site) + 1', a));
    System.debug(z.eval(asZero, dbl, 'VALUE(Site)', a));
    System.debug(z.eval(asZero, bool, 'VALUE(Site) = 0', a));
}
System.debug(z.eval(true, dbl, 'Parent.NumberOfEmployees + 1', new Account(Name = 'Acme', Parent = new Account())));
System.debug(z.eval(true, dbl, 'NumberOfEmployees', new Account(NumberOfEmployees = 7)));
