// What a record-triggered flow raises when a logged Send Email with a template is refused (flow Sb_Email_Log_Template_Record).
delete [SELECT Id FROM EmailTemplate WHERE DeveloperName LIKE 'Sb_No_%'];
Id me = UserInfo.getUserId();
insert new List<EmailTemplate>{
    new EmailTemplate(Name = 'Sb_No_Text', DeveloperName = 'Sb_No_Text', TemplateType = 'text', FolderId = me, IsActive = true, Subject = 'M {!Account.Name}', Body = '[{!Account.Name}|{!Account.Phone}|{!Contact.FirstName}|{!Lead.Company}|{!Opportunity.Name}]'),
    new EmailTemplate(Name = 'Sb_No_Light', DeveloperName = 'Sb_No_Light', TemplateType = 'custom', FolderId = me, IsActive = true, Subject = 'ML {{{Account.Name}}}', HtmlValue = '<p>[{{{Account.Phone}}}]</p>', UiType = 'SFX')
};
// next transaction
String named(String s, Map<Id, String> names) {
    for (Id i : names.keySet()) s = s.replace(i, names.get(i)).replace(String.valueOf(i).left(15), names.get(i));
    return s;
}
Account a = new Account(Name = 'Own Account', Phone = '111');
Account other = new Account(Name = 'Related Account', Phone = '222');
insert new List<Account>{ a, other };
Contact c = new Contact(LastName = 'Merged', FirstName = 'Mona', AccountId = a.Id, Email = 'sandbar-contact@example.com');
Contact lone = new Contact(LastName = 'Lone', Email = 'sandbar-lone@example.com');
Contact mute = new Contact(LastName = 'Mute', AccountId = a.Id);
insert new List<Contact>{ c, lone, mute };
Lead l = new Lead(LastName = 'Merged Lead', Company = 'Lead Company', Email = 'sandbar-lead@example.com');
insert l;
Opportunity o = new Opportunity(Name = 'Merge Opp', StageName = 'Open', CloseDate = Date.today(), AccountId = other.Id);
insert o;
Map<Id, String> names = new Map<Id, String>{ a.Id => 'the account', other.Id => 'the other account', c.Id => 'the contact', lone.Id => 'the lone contact', mute.Id => 'the mute contact', l.Id => 'the lead', o.Id => 'the opportunity', UserInfo.getUserId() => 'me' };
Map<String, Id> templates = new Map<String, Id>();
for (EmailTemplate t : [SELECT Id, DeveloperName FROM EmailTemplate WHERE DeveloperName LIKE 'Sb_No_%']) {
    templates.put(t.DeveloperName, t.Id);
    names.put(t.Id, t.DeveloperName);
}
Id text = templates.get('Sb_No_Text');
try {
    insert new Sb_Flow__c(Name = String.valueOf(text), Mode__c = 'tlog_', Note__c = null);
    System.debug('G no recipient saved');
} catch (Exception e) {
    System.debug('G no recipient ' + named(e.getMessage(), names).replaceAll('Error ID: [0-9()-]+( \\([0-9-]+\\))?', 'Error ID: x'));
}
try {
    insert new Sb_Flow__c(Name = 'none', Mode__c = 'tlog_', Note__c = c.Id);
    System.debug('H no template saved');
} catch (Exception e) {
    System.debug('H no template ' + named(e.getMessage(), names).replaceAll('Error ID: [0-9()-]+( \\([0-9-]+\\))?', 'Error ID: x'));
}
try {
    insert new Sb_Flow__c(Name = String.valueOf(text), Mode__c = 'tlog_' + a.Id, Note__c = mute.Id);
    System.debug('I mute contact saved');
} catch (Exception e) {
    System.debug('I mute contact ' + named(e.getMessage(), names).replaceAll('Error ID: [0-9()-]+( \\([0-9-]+\\))?', 'Error ID: x'));
}
try {
    insert new Sb_Flow__c(Name = String.valueOf(text), Mode__c = 'tlog_', Note__c = a.Id);
    System.debug('J account recipient saved');
} catch (Exception e) {
    System.debug('J account recipient ' + named(e.getMessage(), names).replaceAll('Error ID: [0-9()-]+( \\([0-9-]+\\))?', 'Error ID: x'));
}
try {
    insert new Sb_Flow__c(Name = String.valueOf(a.Id), Mode__c = 'tlog_', Note__c = c.Id);
    System.debug('K bad template id saved');
} catch (Exception e) {
    System.debug('K bad template id ' + named(e.getMessage(), names).replaceAll('Error ID: [0-9()-]+( \\([0-9-]+\\))?', 'Error ID: x') + ' 18 characters ' + e.getMessage().contains(String.valueOf(a.Id)));
}
try {
    insert new Sb_Flow__c(Name = String.valueOf(text), Mode__c = 'tlog_' + a.Id, Note__c = l.Id);
    System.debug('L lead and account saved');
} catch (Exception e) {
    System.debug('L lead and account ' + named(e.getMessage(), names).replaceAll('Error ID: [0-9()-]+( \\([0-9-]+\\))?', 'Error ID: x'));
}
try {
    insert new Sb_Flow__c(Name = String.valueOf(text), Mode__c = 'tlog_', Note__c = mute.Id);
    System.debug('M mute, no related saved');
} catch (Exception e) {
    System.debug('M mute, no related ' + named(e.getMessage(), names).replaceAll('Error ID: [0-9()-]+( \\([0-9-]+\\))?', 'Error ID: x'));
}
try {
    insert new Sb_Flow__c(Name = String.valueOf(templates.get('Sb_No_Light')), Mode__c = 'tlog_', Note__c = lone.Id);
    System.debug('N render fails saved');
} catch (Exception e) {
    System.debug('N render fails ' + named(e.getMessage(), names).replaceAll('Error ID: [0-9()-]+( \\([0-9-]+\\))?', 'Error ID: x'));
}
// next transaction
delete [SELECT Id FROM EmailTemplate WHERE DeveloperName LIKE 'Sb_No_%'];
