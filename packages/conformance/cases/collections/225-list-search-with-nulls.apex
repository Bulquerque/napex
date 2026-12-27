// List.contains and List.indexOf where the element or the value searched for is null, and the class has its own equals.
class Sided {
    String k;
    Boolean agrees;
    Sided(String k, Boolean agrees) {
        this.k = k;
        this.agrees = agrees;
    }
    public Boolean equals(Object other) {
        System.debug('equals on ' + k + ' with ' + (other == null ? 'null' : ((Sided) other).k));
        return agrees;
    }
    public Integer hashCode() {
        return 1;
    }
}
Sided yes = new Sided('yes', true);
Sided no = new Sided('no', false);
System.debug('null element, object searched');
System.debug(new List<Sided>{ null }.contains(yes));
System.debug(new List<Sided>{ null }.indexOf(yes));
System.debug(new List<Sided>{ null, no }.contains(yes));
System.debug(new List<Sided>{ null, yes }.indexOf(no));
System.debug('null searched');
System.debug(new List<Sided>{ yes, no }.contains(null));
System.debug(new List<Sided>{ yes, no }.indexOf(null));
System.debug(new List<Sided>{ yes, null }.contains(null));
System.debug(new List<Sided>{ yes, null }.indexOf(null));
System.debug('null searched among null');
System.debug(new List<Sided>{ null }.indexOf(null));
