// getSObjectType() of a field describe: the object the field is on, however the describe is reached
void show(String how, Schema.DescribeFieldResult d) {
    System.debug(how + ' ' + d.getSObjectType() + ' ' + d.getName());
}
show('token', Account.Name.getDescribe());
show('custom field', Sb_Child__c.Parent__c.getDescribe());
show('system field', Sb_Child__c.CreatedById.getDescribe());
show('custom field of a standard object', Schema.SObjectType.Account.fields.Industry);
show('fields map', Contact.SObjectType.getDescribe().fields.getMap().get('accountid').getDescribe());
show('task', Task.WhoId.getDescribe());
show('event', Event.WhoId.getDescribe());
show('custom metadata', Sb_Setting__mdt.DeveloperName.getDescribe());
show('custom setting', Sb_Hier__c.SetupOwnerId.getDescribe());
show('platform event', Sb_Event__e.ReplayId.getDescribe());
show('share', AccountShare.UserOrGroupId.getDescribe());
System.debug(Account.Name.getDescribe().getSObjectType() == Account.SObjectType);
System.debug(Account.Name.getDescribe().getSObjectType() == Contact.SObjectType);
System.debug(Account.Name.getDescribe().getSObjectType().getDescribe().getName());
System.debug(Account.Name.getDescribe().getSobjectType());
System.debug(Contact.AccountId.getDescribe().sObjectType);
System.debug(Schema.SObjectType.Contact.fields.AccountId.sObjectType == Contact.SObjectType);
Schema.DescribeFieldResult none;
try {
    System.debug(none.getSObjectType());
} catch (NullPointerException e) {
    System.debug(e.getMessage());
}
