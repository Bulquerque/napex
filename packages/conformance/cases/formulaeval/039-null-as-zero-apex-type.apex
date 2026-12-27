// treatNumericNullAsZero over an Apex class: null Integer, Long, Double and Decimal members
class Sb_Zero {
    String eval(Boolean asZero, FormulaEval.FormulaReturnType kind, String text, Sb_FxNumbers n) {
        String name = (asZero == null ? 'unset' : String.valueOf(asZero)) + ' ' + text;
        try {
            FormulaEval.FormulaBuilder b = Formula.builder().withType(Sb_FxNumbers.class).withReturnType(kind).withFormula(text);
            if (asZero != null) {
                b.treatNumericNullAsZero(asZero);
            }
            return name + ' = ' + b.build().evaluate(n);
        } catch (Exception e) {
            return name + ' threw ' + e.getTypeName() + ': ' + e.getMessage();
        }
    }
}
Sb_Zero z = new Sb_Zero();
Sb_FxNumbers n = new Sb_FxNumbers();
FormulaEval.FormulaReturnType bool = FormulaEval.FormulaReturnType.BOOLEAN;
FormulaEval.FormulaReturnType dbl = FormulaEval.FormulaReturnType.DOUBLE;
FormulaEval.FormulaReturnType str = FormulaEval.FormulaReturnType.STRING;
for (Boolean asZero : new List<Boolean>{ true, false, null }) {
    for (String member : new List<String>{ 'whole', 'big', 'fraction', 'amount' }) {
        System.debug(z.eval(asZero, dbl, member, n));
        System.debug(z.eval(asZero, dbl, member + ' + 1', n));
        System.debug(z.eval(asZero, bool, member + ' = 0', n));
        System.debug(z.eval(asZero, bool, member + ' < 1', n));
        System.debug(z.eval(asZero, bool, 'ISBLANK(' + member + ')', n));
        System.debug(z.eval(asZero, dbl, 'BLANKVALUE(' + member + ', 5)', n));
    }
    System.debug(z.eval(asZero, str, '"n=" & TEXT(whole)', n));
    System.debug(z.eval(asZero, bool, 'ISBLANK(label)', n));
    System.debug(z.eval(asZero, dbl, 'record.NumberOfEmployees', n));
    System.debug(z.eval(asZero, dbl, 'record.NumberOfEmployees + 1', n));
    System.debug(z.eval(asZero, bool, 'record.AnnualRevenue = 0', n));
    System.debug(z.eval(asZero, bool, 'ISBLANK(record.NumberOfEmployees)', n));
}
n.record = new Account(Name = 'Acme');
for (Boolean asZero : new List<Boolean>{ true, false, null }) {
    System.debug(z.eval(asZero, dbl, 'record.NumberOfEmployees', n));
    System.debug(z.eval(asZero, dbl, 'record.NumberOfEmployees + 1', n));
    System.debug(z.eval(asZero, bool, 'record.AnnualRevenue = 0', n));
}
