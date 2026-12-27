// A String argument where one overload takes an Id and the others take no String.
String pick(Id value) { return 'Id'; }
String pick(SObject value) { return 'SObject'; }
String pick(List<SObject> value) { return 'List<SObject>'; }
String pick(Map<Id, SObject> value) { return 'Map<Id, SObject>'; }
String pick(Iterable<Id> value) { return 'Iterable<Id>'; }
String two(Id value) { return 'Id'; }
String two(SObject value) { return 'SObject'; }
String many(Iterable<Id> value) { return 'Iterable<Id>'; }
String many(Id value) { return 'Id ' + (value == null); }
void attempt(String value) {
    try {
        System.debug(pick(value));
    } catch (Exception e) {
        System.debug(e.getTypeName() + ' ' + e.getMessage());
    }
}
String held = UserInfo.getUserId();
String none = null;
attempt(held);
attempt(none);
attempt('');
attempt('abc');
System.debug(two(held));
System.debug(two(none));
System.debug(many(held));
System.debug(many(none));
try {
    System.debug(many(''));
} catch (Exception e) {
    System.debug(e.getTypeName() + ' ' + e.getMessage());
}
System.debug(pick(String.valueOf(held)));
System.debug(pick(new FlowExecutionErrorEvent().FlowVersionId));
