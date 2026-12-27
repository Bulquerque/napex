// Search.query of a null, empty or blank text, with and without an AccessLevel.
String nothing = null;
for (String q : new List<String>{ nothing, '', '   ' }) {
    try {
        System.debug(Search.query(q).size());
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
    try {
        System.debug(Search.query(q, AccessLevel.USER_MODE).size());
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
    try {
        System.debug(Search.query(q, null).size());
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
}
System.debug(Limits.getSoslQueries());
