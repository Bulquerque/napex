// The accessors of one row of a DmlException the platform never raised, each in a transaction of its own.
DmlException e = new DmlException('never thrown');
try {
    System.debug(e.getDmlIndex(0));
} catch (Exception x) {
    System.debug('caught ' + x.getTypeName() + ' ' + x.getMessage());
}
// next transaction
DmlException e = new DmlException('never thrown');
try {
    System.debug(e.getDmlId(0));
} catch (Exception x) {
    System.debug('caught ' + x.getTypeName() + ' ' + x.getMessage());
}
// next transaction
DmlException e = new DmlException('never thrown');
try {
    System.debug(e.getDmlMessage(0));
} catch (Exception x) {
    System.debug('caught ' + x.getTypeName() + ' ' + x.getMessage());
}
// next transaction
DmlException e = new DmlException('never thrown');
try {
    System.debug(e.getDmlStatusCode(0));
} catch (Exception x) {
    System.debug('caught ' + x.getTypeName() + ' ' + x.getMessage());
}
// next transaction
DmlException e = new DmlException('never thrown');
try {
    System.debug(e.getDmlType(0));
} catch (Exception x) {
    System.debug('caught ' + x.getTypeName() + ' ' + x.getMessage());
}
// next transaction
DmlException e = new DmlException('never thrown');
try {
    System.debug(e.getDmlFieldNames(0));
} catch (Exception x) {
    System.debug('caught ' + x.getTypeName() + ' ' + x.getMessage());
}
