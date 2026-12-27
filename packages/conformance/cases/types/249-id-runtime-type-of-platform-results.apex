// The runtime type an Object shows for the Ids of platform results: lists of Ids, result getters, triggers, jobs, messages and custom metadata.
void each(String label, List<Object> all) {
    String out = label;
    for (Object o : all) out += ' ' + Sb_IdTypes.k(o);
    System.debug(out);
}
Account a = new Account(Name = 'SbIdTrig');
Database.SaveResult[] saved = Database.insert(new List<Account>{ a });
System.debug('save ' + Sb_IdTypes.k(saved[0].getId()) + ' ' + Sb_IdTypes.k(saved[0].id));
update a;
Account master = new Account(Name = 'SbIdMaster');
Account loser = new Account(Name = 'SbIdLoser');
insert new List<Account>{ master, loser };
Contact c = new Contact(LastName = 'Sb', AccountId = loser.Id);
insert c;
Database.MergeResult merged = Database.merge(master, loser);
System.debug('merge ' + Sb_IdTypes.k(merged.getId()));
for (Object o : merged.getMergedRecordIds()) System.debug('merged loop ' + Sb_IdTypes.k(o));
each('merged as objects', (List<Object>) merged.getMergedRecordIds());
System.debug('merged first ' + Sb_IdTypes.k(merged.getMergedRecordIds()[0]));
for (Object o : merged.getUpdatedRelatedIds()) System.debug('related loop ' + Sb_IdTypes.k(o));
Database.DeleteResult gone = Database.delete(c);
Database.UndeleteResult back = Database.undelete(c);
Database.delete(c);
Database.EmptyRecycleBinResult[] emptied = Database.emptyRecycleBin(new List<Id>{ c.Id });
System.debug('results ' + Sb_IdTypes.k(gone.getId()) + ' ' + Sb_IdTypes.k(back.getId()) + ' ' + Sb_IdTypes.k(emptied[0].getId()));
try {
    insert new List<Account>{ new Account(Id = master.Id, Name = 'x') };
} catch (DmlException e) {
    System.debug('dml id ' + Sb_IdTypes.k(e.getDmlId(0)));
}
try {
    update new List<Account>{ new Account(Id = master.Id, Name = null) };
} catch (DmlException e) {
    System.debug('dml update id ' + Sb_IdTypes.k(e.getDmlId(0)));
}
Lead lead = new Lead(LastName = 'SbIdLead', Company = 'SbIdCo');
insert lead;
Database.LeadConvert convert = new Database.LeadConvert();
convert.setLeadId(lead.Id);
convert.setConvertedStatus([SELECT MasterLabel FROM LeadStatus WHERE IsConverted = true LIMIT 1].MasterLabel);
System.debug('convert ' + Sb_IdTypes.k(convert.getLeadId()) + ' ' + Sb_IdTypes.k(convert.getAccountId()));
Database.LeadConvertResult converted = Database.convertLead(convert);
System.debug('converted ' + Sb_IdTypes.k(converted.getLeadId()) + ' ' + Sb_IdTypes.k(converted.getAccountId()) + ' ' + Sb_IdTypes.k(converted.getContactId()) + ' ' + Sb_IdTypes.k(converted.getOpportunityId()));
Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
String userText = UserInfo.getUserId();
mail.setTargetObjectId(userText);
mail.setWhatId(master.Id);
System.debug('mail ' + Sb_IdTypes.k(mail.getTargetObjectId()) + ' ' + Sb_IdTypes.k(mail.getWhatId()));
System.debug('record type ' + Sb_IdTypes.k(Schema.SObjectType.Account.getRecordTypeInfosByDeveloperName().get('Master').getRecordTypeId()));
Sb_Entity__mdt row = [SELECT Id, DeveloperName, Entity__c FROM Sb_Entity__mdt WHERE DeveloperName = 'Standard'];
System.debug('metadata ' + Sb_IdTypes.k(row.Id) + ' ' + Sb_IdTypes.k(row.get('Id')) + ' ' + Sb_IdTypes.k(row.Entity__c));
System.debug('metadata instance ' + Sb_IdTypes.k(Sb_Entity__mdt.getInstance('Standard').Id));
String scheduled = System.schedule('SbIdTypes2' + Crypto.getRandomInteger(), '0 0 0 1 1 ? 2099', new Sb_IdBatch());
System.debug('schedule ' + Sb_IdTypes.k(scheduled));
System.abortJob(scheduled);
System.debug('enqueue ' + Sb_IdTypes.k(System.enqueueJob(new Sb_IdJob())) + ' ' + Sb_IdTypes.k(Database.executeBatch(new Sb_IdBatch())));
String saveJson = JSON.serialize(saved[0]);
Database.SaveResult read = (Database.SaveResult) JSON.deserialize(saveJson, Database.SaveResult.class);
System.debug('json save ' + Sb_IdTypes.k(read.getId()));
Approval.ProcessResult approved = (Approval.ProcessResult) JSON.deserialize('{"success":true,"newWorkitemIds":["001000000000001AAA"],"instanceId":"001000000000001AAA"}', Approval.ProcessResult.class);
System.debug('approval ' + Sb_IdTypes.k(approved.getInstanceId()) + ' ' + Sb_IdTypes.k(approved.getNewWorkitemIds()[0]));
for (Object o : approved.getNewWorkitemIds()) System.debug('approval loop ' + Sb_IdTypes.k(o));
for (Sb_Entity__mdt each2 : [SELECT DeveloperName, Entity__c, Field__c FROM Sb_Entity__mdt ORDER BY DeveloperName]) {
    System.debug('entity ' + each2.DeveloperName + ' ' + Sb_IdTypes.k(each2.Entity__c) + ' ' + Sb_IdTypes.k(each2.get('Field__c')));
}
Sb_NpspItem__mdt item = [SELECT Id, Group__c, Group__r.Id FROM Sb_NpspItem__mdt WHERE DeveloperName = 'Sb_Ant'];
System.debug('relationship ' + Sb_IdTypes.k(item.Group__c) + ' ' + Sb_IdTypes.k(item.get('Group__c')) + ' ' + Sb_IdTypes.k(item.Group__r.Id));
mail = new Messaging.SingleEmailMessage();
mail.setTemplateId('00X000000000001');
mail.setOrgWideEmailAddressId('0D2000000000001');
System.debug('mail template ' + Sb_IdTypes.k(mail.getTemplateId()) + ' ' + Sb_IdTypes.k(mail.getOrgWideEmailAddressId()));
Approval.LockResult locked = (Approval.LockResult) JSON.deserialize('{"success":true,"id":"001000000000001AAA"}', Approval.LockResult.class);
Approval.UnlockResult unlocked = (Approval.UnlockResult) JSON.deserialize('{"success":true,"id":"001000000000001AAA"}', Approval.UnlockResult.class);
Approval.ProcessResult processed = (Approval.ProcessResult) JSON.deserialize('{"success":true,"entityId":"001000000000001AAA"}', Approval.ProcessResult.class);
System.debug('approval ids ' + Sb_IdTypes.k(locked.getId()) + ' ' + Sb_IdTypes.k(unlocked.getId()) + ' ' + Sb_IdTypes.k(processed.getEntityId()));
