// The rows of a DmlException that was constructed and thrown by the script.
try {
    throw new DmlException('by hand');
} catch (DmlException e) {
    System.debug(e.getMessage());
    System.debug(e.getNumDml());
    System.debug('after');
}
