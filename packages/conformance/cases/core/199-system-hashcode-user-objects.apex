// System.hashCode of objects: an override is called, an object without one keeps its own number, an override that fails fails the call.
class Plain {
    Integer x = 1;
}
class Keyed {
    public Boolean equals(Object other) {
        return other instanceof Keyed;
    }
    public Integer hashCode() {
        System.debug('hashCode called');
        return 42;
    }
}
class Empty {
    public Integer hashCode() {
        return null;
    }
}
class Failing {
    public Integer hashCode() {
        throw new IllegalArgumentException('no hash');
    }
}
Plain p = new Plain();
Object held = p;
System.debug(System.hashCode(p) == System.hashCode(p));
System.debug(System.hashCode(p) == System.hashCode(held));
System.debug(System.hashCode(p) == p.hashCode());
System.debug(System.hashCode(p) == System.hashCode(new Plain()));
System.debug(System.hashCode(new Keyed()));
System.debug(System.hashCode(new List<Keyed>{ new Keyed() }));
try {
    System.debug(System.hashCode(new Empty()));
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
try {
    System.debug(System.hashCode(new Failing()));
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
