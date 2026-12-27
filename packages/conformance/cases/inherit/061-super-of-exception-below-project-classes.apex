// super in exception classes with project classes between them and Exception, one of them abstract.
Sb_SuperBelowException below = new Sb_SuperBelowException('low', 1);
System.debug(below.getMessage());
System.debug(below.type());
System.debug(below.platformText());
System.debug(below.toString());
System.debug(below);
Sb_SuperParsingException parsing = new Sb_SuperParsingException('bad', 1);
System.debug(parsing.getMessage());
System.debug(parsing.raw());
System.debug(parsing.inherited());
System.debug(parsing.toString());
System.debug(parsing);
System.debug(parsing.getTypeName());
System.debug(parsing.text());
System.debug(parsing.type());
try {
    throw parsing;
} catch (Sb_SuperAwareException e) {
    System.debug(e.getMessage());
    System.debug(e.toString());
}
Sb_SuperStemException stem = new Sb_SuperStemException('s');
System.debug(stem.rootType());
System.debug(stem.stemType());
System.debug(stem.rootText());
System.debug(stem.stemText());
new Sb_SuperRetryException('r').show();
System.debug(new Sb_SuperNest.LeafException().type());
