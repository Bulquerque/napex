// getChildRelationships() lists the relationships by child object and then by field, Task, Event, history objects and those only Apex lists among them.
for (Schema.SObjectType t : new List<Schema.SObjectType>{ Pricebook2.SObjectType, Sb_Hist__c.SObjectType, Sb_Child__c.SObjectType }) {
    List<String> out = new List<String>();
    for (Schema.ChildRelationship c : t.getDescribe().getChildRelationships()) out.add(c.getChildSObject() + '.' + c.getField());
    System.debug(t + ' ' + out.size() + ' ' + String.join(out, ' '));
}
List<String> picked = new List<String>();
for (Schema.ChildRelationship c : Account.SObjectType.getDescribe().getChildRelationships()) {
    String child = String.valueOf(c.getChildSObject());
    if (child == 'Task' || child == 'Event' || child == 'AccountHistory' || child.startsWith('Collab') || child.startsWith('ActivityRecurrence')) picked.add(child + '.' + c.getField());
}
System.debug('Account ' + String.join(picked, ' '));
System.debug('CaseTeamRole ' + CaseTeamRole.SObjectType.getDescribe().getChildRelationships().size());
System.debug('AccountShare ' + AccountShare.SObjectType.getDescribe().getChildRelationships().size());
