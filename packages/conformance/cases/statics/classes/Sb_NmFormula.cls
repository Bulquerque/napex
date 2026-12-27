public virtual class Sb_NmFormula {
    protected final String formula;
    protected LoggingLevel loggingLevel;
    private Color color;

    public enum Color { RED }

    public Sb_NmFormula(String formula) {
        this.formula = formula;
    }

    public static Object evaluate(String text) {
        return Formula.builder().withType(Account.class).withReturnType(FormulaEval.FormulaReturnType.STRING).withFormula(text).build().evaluate(new Account(Name = 'Sb'));
    }

    public static Object level() {
        return LoggingLevel.ERROR;
    }

    public static Object red() {
        return Color.RED;
    }

    public Integer length() {
        return Formula.length();
    }

    public class Part {
        public Object evaluate() {
            return Formula.builder().withType(Account.class).withReturnType(FormulaEval.FormulaReturnType.STRING).withFormula('Name').build().evaluate(new Account(Name = 'Part'));
        }
    }
}
