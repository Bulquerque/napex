// The record type infos of standard objects an org lets no record type on: each of the four forms, and every getter of what one holds.
for (Schema.SObjectType t : new List<Schema.SObjectType>{ User.SObjectType, Group.SObjectType, UserRole.SObjectType, Profile.SObjectType, Organization.SObjectType, PermissionSet.SObjectType, ApexClass.SObjectType, Attachment.SObjectType, OpportunityLineItem.SObjectType, GroupMember.SObjectType, ContentDocument.SObjectType, AccountHistory.SObjectType, AccountShare.SObjectType, AccountChangeEvent.SObjectType }) {
    Schema.DescribeSObjectResult d = t.getDescribe(SObjectDescribeOptions.DEFERRED);
    List<Schema.RecordTypeInfo> infos = d.getRecordTypeInfos();
    Map<String, Schema.RecordTypeInfo> byDeveloperName = d.getRecordTypeInfosByDeveloperName();
    Map<String, Schema.RecordTypeInfo> byName = d.getRecordTypeInfosByName();
    Map<Id, Schema.RecordTypeInfo> byId = d.getRecordTypeInfosById();
    System.debug(t + ' ' + infos.size() + ' ' + byDeveloperName.size() + ' ' + byName.size() + ' ' + byId.size() + ' ' + d.recordTypeInfos.size());
    System.debug(byDeveloperName.get('Master'));
    System.debug(byName.containsKey('Master'));
    for (Schema.RecordTypeInfo i : infos) {
        System.debug(i.getName() + ' ' + i.getDeveloperName() + ' ' + i.getRecordTypeId() + ' ' + i.isMaster() + ' ' + i.isActive() + ' ' + i.isAvailable() + ' ' + i.isDefaultRecordTypeMapping());
    }
}
System.debug(User.SObjectType.getDescribe().getRecordTypeInfos());
System.debug(User.SObjectType.getDescribe().getRecordTypeInfosByDeveloperName());
System.debug(Group.SObjectType.getDescribe().getRecordTypeInfosById());
System.debug(Schema.SObjectType.User.getRecordTypeInfosByName());
for (String name : new List<String>{ 'CollaborationGroup', 'ListEmail', 'Announcement' }) {
    Schema.DescribeSObjectResult d = Schema.describeSObjects(new List<String>{ name })[0];
    Schema.RecordTypeInfo i = d.getRecordTypeInfosByDeveloperName().get('Master');
    System.debug(name + ' ' + d.getRecordTypeInfos().size() + ' ' + i.getName() + ' ' + i.getRecordTypeId() + ' ' + i.isMaster() + ' ' + i.isActive() + ' ' + i.isAvailable() + ' ' + i.isDefaultRecordTypeMapping());
    System.debug(d.getRecordTypeInfosByName().containsKey('Master') + ' ' + d.getRecordTypeInfosById().get(i.getRecordTypeId()).getName());
}
