// List.contains and List.indexOf with an asymmetric equals: whether the element or the argument is asked.
class Sided {
    String k;
    Boolean agrees;
    Sided(String k, Boolean agrees) {
        this.k = k;
        this.agrees = agrees;
    }
    public Boolean equals(Object other) {
        System.debug('equals on ' + k);
        return agrees;
    }
    public Integer hashCode() {
        return 1;
    }
}
Sided yes = new Sided('yes', true);
Sided no = new Sided('no', false);
System.debug(new List<Sided>{ yes }.contains(no));
System.debug(new List<Sided>{ no }.contains(yes));
System.debug(new List<Sided>{ yes }.indexOf(no));
System.debug(new List<Sided>{ no }.indexOf(yes));
