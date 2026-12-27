// An uncaught exception of a class that sets its message through super and overrides getMessage.
System.debug('first');
throw new Sb_SuperParsingException('bad', 1);
// next transaction
throw new Sb_SuperGetterException('given');
// next transaction
throw new Sb_SuperOverException('start');
// next transaction
throw new Sb_SuperTextException('a');
