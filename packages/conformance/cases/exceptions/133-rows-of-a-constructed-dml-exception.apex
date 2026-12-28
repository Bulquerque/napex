// The rows of a DmlException that was constructed and never thrown.
DmlException e = new DmlException('never thrown');
System.debug(e.getMessage());
try {
    System.debug(e.getNumDml());
} catch (Exception x) {
    System.debug('caught ' + x.getTypeName() + ' ' + x.getMessage());
}
System.debug('after');
