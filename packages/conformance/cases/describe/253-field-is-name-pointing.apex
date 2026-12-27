// isNamePointing(): whether SOQL reads a lookup through the Name object, which the number of its targets does not tell
void show(Schema.SObjectField field) {
    Schema.DescribeFieldResult d = field.getDescribe();
    System.debug(d.getSObjectType() + '.' + d.getName() + ' targets=' + d.getReferenceTo().size() + ' ' + d.isNamePointing());
}
show(Contact.AccountId);
show(Account.OwnerId);
show(Case.OwnerId);
show(Task.WhoId);
show(Task.OwnerId);
show(Event.WhoId);
show(AccountHistory.CreatedById);
show(Account.CreatedById);
show(FieldPermissions.ParentId);
show(GroupMember.UserOrGroupId);
show(CampaignMember.LeadOrContactId);
show(Dashboard.FolderId);
show(User.DelegatedApproverId);
show(AccountChangeEvent.OwnerId);
show(Account.Name);
show(Account.Id);
show(Account.BillingAddress);
show(Sb_Child__c.Parent__c);
show(Sb_Parent__c.OwnerId);
show(Sb_Parent__c.CreatedById);
show(Sb_Parent__c.Name);
show(Sb_Hier__c.SetupOwnerId);
show(Sb_List__c.SetupOwnerId);
show(Sb_Parent__Share.UserOrGroupId);
show(Sb_Parent__Share.ParentId);
show(Sb_Hist__History.CreatedById);
show(Sb_Hist__History.ParentId);
show(Sb_Event__e.CreatedById);
show(Sb_Parent__c.LastModifiedById);
show(Sb_Parent__Share.LastModifiedById);
show(FlowExecutionErrorEvent.UserId);
show(FlowExecutionErrorEvent.InterviewStartedById);
show(FlowExecutionErrorEvent.CreatedById);
show(Sb_Formula__c.OwnerId);
show(Sb_NpspItem__mdt.Group__c);
System.debug(Task.WhatId.getDescribe().isNamePointing());
System.debug(Task.WhatId.getDescribe().namePointing);
System.debug(Schema.SObjectType.Contact.fields.AccountId.namePointing);
Schema.DescribeFieldResult none;
try {
    System.debug(none.isNamePointing());
} catch (NullPointerException e) {
    System.debug(e.getMessage());
}

Map<String, Schema.SObjectType> types = Schema.getGlobalDescribe();
for (String name : new List<String>{
    'Account', 'AccountFeed', 'AccountShare', 'Asset', 'Attachment', 'Campaign', 'Case', 'CaseComment', 'Contact', 'ContentDocumentLink',
    'ContentVersion', 'Contract', 'EmailMessage', 'EntitySubscription', 'Event', 'FeedComment', 'FeedItem', 'Group', 'Lead', 'Note',
    'ObjectPermissions', 'Opportunity', 'Order', 'PermissionSetAssignment', 'ProcessInstance', 'ProcessInstanceWorkitem', 'QueueSObject',
    'SetupEntityAccess', 'Task', 'TopicAssignment', 'User'
}) {
    List<String> pointing = new List<String>();
    for (Schema.SObjectField field : types.get(name).getDescribe().fields.getMap().values()) {
        if (field.getDescribe().isNamePointing()) {
            pointing.add(field.getDescribe().getName());
        }
    }
    pointing.sort();
    System.debug(name + ' ' + String.join(pointing, ' '));
}
