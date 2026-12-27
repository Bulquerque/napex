// Declared constructors of the same arity that cannot take the arguments leave each inherited exception constructor in reach, by new and by this().
class Sb_CodedException extends Exception {
    public String made = 'inherited';
    public Sb_CodedException(Integer code) {
        this();
        made = 'code';
    }
    public Sb_CodedException(Boolean flag) {
        this('by flag');
        made = 'flag';
    }
    public Sb_CodedException(Date day) {
        this(new MathException('by date'));
        made = 'date';
    }
    public Sb_CodedException(Integer code, Integer other) {
        this('pair', new MathException('by pair'));
        made = 'pair';
    }
}
void show(Sb_CodedException e) {
    System.debug(e.made);
    System.debug(e.getMessage());
    System.debug(e.getCause() == null ? 'no cause' : e.getCause().getMessage());
}
MathException cause = new MathException('inner');
show(new Sb_CodedException());
show(new Sb_CodedException('text'));
show(new Sb_CodedException(cause));
show(new Sb_CodedException('both', cause));
show(new Sb_CodedException(1));
show(new Sb_CodedException(true));
show(new Sb_CodedException(Date.newInstance(2026, 1, 2)));
show(new Sb_CodedException(1, 2));
