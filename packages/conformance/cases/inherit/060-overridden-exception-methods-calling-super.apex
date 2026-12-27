// Methods of Exception overridden in a class, each calling the one it overrides.
Sb_SuperOverException over = new Sb_SuperOverException('start');
System.debug(over.getMessage());
over.setMessage('next');
System.debug(over.getMessage());
over.initCause(new MathException('why'));
System.debug(over.getCause().getMessage());
System.debug(over.getStackTraceString());
System.debug(over.getLineNumber());
System.debug(over.toString());
System.debug(over);
System.debug(String.valueOf(over));
System.debug('' + over);
System.debug(over.getTypeName());
System.debug(new List<Exception>{ over });
Exception seen = over;
System.debug(seen.getMessage());
System.debug(seen.getStackTraceString());
System.debug(seen.getLineNumber());
System.debug(seen);
try {
    throw over;
} catch (Exception e) {
    System.debug(e.getMessage());
}
Sb_SuperGetterException got = new Sb_SuperGetterException('given');
System.debug(got.raw());
System.debug(got.text());
System.debug(got.toString());
System.debug(got);
try {
    throw got;
} catch (Exception e) {
    System.debug(e.getMessage());
    System.debug(e.toString());
    System.debug(e);
}
Sb_SuperSetterException quiet = new Sb_SuperSetterException('kept');
System.debug(quiet.getMessage());
quiet.setMessage('dropped');
System.debug(quiet.getMessage());
quiet.force('forced');
System.debug(quiet.getMessage());
Sb_SuperSetterException caused = new Sb_SuperSetterException(new MathException('given cause'));
System.debug(caused.getCause().getMessage());
caused = new Sb_SuperSetterException('both', new MathException('both cause'));
System.debug(caused.getMessage());
System.debug(caused.getCause().getMessage());
for (Sb_SuperTextException e : new List<Sb_SuperTextException>{ new Sb_SuperTextException('a'), new Sb_SuperTextException(), new Sb_SuperTextException('') }) {
    System.debug(e.toString());
    System.debug(e.text());
    System.debug(e);
    System.debug(String.valueOf(e));
    System.debug('c ' + e);
    System.debug(new List<Object>{ e });
    e.setMessage(null);
    System.debug(e);
    try {
        throw e;
    } catch (Exception caught) {
        System.debug(caught);
        System.debug(caught.toString());
    }
}
