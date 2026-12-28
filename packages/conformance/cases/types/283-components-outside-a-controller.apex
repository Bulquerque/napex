// The other component kinds are refused in anonymous Apex, like the standard ones.
try {
    Object block = new Component.Apex.PageBlock();
    System.debug('built');
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
try {
    Object holder = new Component.Sb_Holder();
    System.debug('built');
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
try {
    Object interview = new Component.Flow.Interview();
    System.debug('built');
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
