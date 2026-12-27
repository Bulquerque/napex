// variant: multi-account-contacts
// The describe of the ChangeEventHeader of the change events only the multi-account-contacts variant holds: its display and SOAP type, printed where they differ, and the count that match.
List<String> objects = 'AccountContactRelationChangeEvent'.split(' ');
Integer same = 0;
for (String name : objects) {
    Schema.DescribeFieldResult f = Schema.getGlobalDescribe().get(name).getDescribe(SObjectDescribeOptions.DEFERRED).fields.getMap().get('ChangeEventHeader').getDescribe();
    if (f.getType() == Schema.DisplayType.COMPLEXVALUE && f.getSoapType() == Schema.SoapType.CHANGE_EVENT_HEADER) same++;
    else System.debug(name + ' ' + f.getType() + ' ' + f.getSoapType());
}
System.debug(same);
