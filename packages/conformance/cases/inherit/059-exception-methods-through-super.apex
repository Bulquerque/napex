// The methods of Exception called through super in a class that extends it.
for (Sb_SuperPlainException e : new List<Sb_SuperPlainException>{ new Sb_SuperPlainException('p'), new Sb_SuperPlainException() }) {
    System.debug(e.which());
    e.show();
    e.rename('renamed');
    System.debug(e.which());
    System.debug(e);
    e.cause(new MathException('why'));
    System.debug(e.getCause().getMessage());
    e.rename(null);
    System.debug(e.which());
    System.debug(e.getMessage());
    System.debug(e);
}
Sb_SuperBuiltException built = new Sb_SuperBuiltException('built', 1);
System.debug(built.getMessage());
System.debug(built);
System.debug(built.getCause().getMessage());
Sb_SuperPlainException twice = new Sb_SuperPlainException('t');
twice.cause(new MathException('first'));
try {
    twice.cause(new MathException('again'));
} catch (Exception e) {
    System.debug(e);
}
