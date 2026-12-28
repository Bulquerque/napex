// A flow Send Email with useEmailTemplate and logEmailOnSend: the Task, EmailMessage and relations for each kind of template, recipient and related record, and what is refused.
delete [SELECT Id FROM EmailTemplate WHERE DeveloperName LIKE 'Sb_Log_%'];
Id me = UserInfo.getUserId();
insert new List<EmailTemplate>{
    new EmailTemplate(Name = 'Sb_Log_Text', DeveloperName = 'Sb_Log_Text', TemplateType = 'text', FolderId = me, IsActive = true, Subject = 'Text {!Contact.FirstName}{!Lead.FirstName} re {!Account.Name}', Body = 'Dear {!Contact.LastName}{!Lead.LastName},\nabout {!Account.Name}.'),
    new EmailTemplate(Name = 'Sb_Log_Custom', DeveloperName = 'Sb_Log_Custom', TemplateType = 'custom', FolderId = me, IsActive = true, Subject = 'Custom {!Contact.FirstName}', Body = 'plain {!Contact.LastName} / {!Account.Name}', HtmlValue = '<p>{!Contact.LastName}</p>\n<p><b>{!Account.Name}</b></p>'),
    new EmailTemplate(Name = 'Sb_Log_Light', DeveloperName = 'Sb_Log_Light', TemplateType = 'custom', UiType = 'SFX', FolderId = me, IsActive = true, Subject = 'Light {{{Recipient.FirstName}}}', HtmlValue = '<p>{{{Recipient.LastName}}}</p>\n<p><b>bold</b> text</p>'),
    new EmailTemplate(Name = 'Sb_Log_Bad', DeveloperName = 'Sb_Log_Bad', TemplateType = 'custom', UiType = 'SFX', FolderId = me, IsActive = true, Subject = 'Bad', HtmlValue = '<p>{{{Account.Name}}}</p>')
};
// next transaction
String who(Id x, Map<Id, String> names) {
    return x == null ? 'null' : names.containsKey(x) ? names.get(x) : 'another ' + x.getSObjectType();
}
String flat(String s, String me, Map<Id, String> names) {
    if (s == null) return 'null';
    String out = s.replaceAll('https://[^"]+/servlet/servlet\\.ImageServer\\?oid=00D\\w{12}&esid=018\\w{12}&from=int', 'TRACKER').replace('\r', '\\r').replace('\n', '\\n').replaceAll('(?i)' + me, 'me');
    for (Id i : names.keySet()) out = out.replace(i, names.get(i)).replace(String.valueOf(i).left(15), names.get(i));
    return out;
}
void logged(String label, Map<String, Object> inputs, Map<Id, String> names, Set<Id> seen) {
    String me = UserInfo.getUserEmail().replace('.', '\\.').replace('+', '\\+');
    Integer before = Limits.getEmailInvocations();
    try {
        Flow.Interview.createInterview('Sb_Email_Log_Template', inputs).start();
        System.debug(label + ' sent, invocations ' + (Limits.getEmailInvocations() - before));
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName() + ': ' + flat(e.getMessage(), me, names) + ', invocations ' + (Limits.getEmailInvocations() - before));
    }
    for (Task t : [SELECT Id, Subject, Status, Priority, TaskSubtype, IsClosed, WhoId, WhatId, OwnerId, ActivityDate, Description FROM Task WHERE Id NOT IN :seen ORDER BY Subject]) {
        seen.add(t.Id);
        names.put(t.Id, 'the task');
        System.debug(label + ' Task ' + t.Subject + '|' + t.Status + '|' + t.Priority + '|' + t.TaskSubtype + '|' + t.IsClosed + '|who ' + who(t.WhoId, names) + '|what ' + who(t.WhatId, names) + '|owner ' + who(t.OwnerId, names) + '|due ' + (t.ActivityDate == null ? 'null' : String.valueOf(Date.today().daysBetween(t.ActivityDate))) + '|' + flat(t.Description, me, names));
    }
    for (EmailMessage m : [SELECT Id, Subject, ToAddress, CcAddress, BccAddress, FromAddress, FromName, ValidatedFromAddress, Status, Incoming, TextBody, HtmlBody, RelatedToId, ActivityId, MessageDate, EmailTemplateId FROM EmailMessage WHERE Id NOT IN :seen ORDER BY Subject]) {
        seen.add(m.Id);
        System.debug(label + ' EmailMessage ' + m.Subject + '|to ' + m.ToAddress + '|cc ' + m.CcAddress + '|bcc ' + m.BccAddress + '|from ' + flat(m.FromAddress, me, names) + '|from name ' + (m.FromName == null ? 'null' : String.valueOf(m.FromName == UserInfo.getName())) + '|validated ' + flat(m.ValidatedFromAddress, me, names) + '|' + m.Status + '|' + m.Incoming + '|related ' + who(m.RelatedToId, names) + '|activity ' + who(m.ActivityId, names) + '|dated ' + (m.MessageDate != null) + '|template ' + who(m.EmailTemplateId, names));
        System.debug(label + ' text ' + flat(m.TextBody, me, names));
        System.debug(label + ' html ' + flat(m.HtmlBody, me, names));
        for (EmailMessageRelation r : [SELECT RelationType, RelationId, RelationAddress, RelationObjectType FROM EmailMessageRelation WHERE EmailMessageId = :m.Id ORDER BY RelationType, RelationAddress]) {
            System.debug(label + ' relation ' + r.RelationType + '|' + who(r.RelationId, names) + '|' + flat(r.RelationAddress, me, names) + '|' + r.RelationObjectType);
        }
    }
}

Account a = new Account(Name = 'Mail Tmpl Account');
insert a;
Contact c = new Contact(LastName = 'Templated', FirstName = 'Carla', AccountId = a.Id, Email = 'sandbar-contact@example.com');
Contact mute = new Contact(LastName = 'Mute', AccountId = a.Id);
insert new List<Contact>{ c, mute };
Lead l = new Lead(LastName = 'Templated Lead', FirstName = 'Lena', Company = 'Mail Tmpl', Email = 'sandbar-lead@example.com');
insert l;
Map<Id, String> names = new Map<Id, String>{ a.Id => 'the account', c.Id => 'the contact', mute.Id => 'the mute contact', l.Id => 'the lead', UserInfo.getUserId() => 'me' };
Map<String, Id> templates = new Map<String, Id>();
for (EmailTemplate t : [SELECT Id, DeveloperName FROM EmailTemplate WHERE DeveloperName LIKE 'Sb_Log_%']) {
    templates.put(t.DeveloperName, t.Id);
    names.put(t.Id, t.DeveloperName);
}
Id text = templates.get('Sb_Log_Text');
Set<Id> seen = new Set<Id>();
logged('A text, related', new Map<String, Object>{ 'vTemplate' => text, 'vRecipient' => c.Id, 'vRelated' => a.Id }, names, seen);
logged('B text', new Map<String, Object>{ 'vTemplate' => text, 'vRecipient' => c.Id }, names, seen);
logged('C custom, related', new Map<String, Object>{ 'vTemplate' => templates.get('Sb_Log_Custom'), 'vRecipient' => c.Id, 'vRelated' => a.Id }, names, seen);
logged('D lightning', new Map<String, Object>{ 'vTemplate' => templates.get('Sb_Log_Light'), 'vRecipient' => c.Id }, names, seen);
logged('E lightning, related', new Map<String, Object>{ 'vTemplate' => templates.get('Sb_Log_Light'), 'vRecipient' => c.Id, 'vRelated' => a.Id }, names, seen);
logged('F text, lead', new Map<String, Object>{ 'vTemplate' => text, 'vRecipient' => l.Id }, names, seen);
logged('G no recipient', new Map<String, Object>{ 'vTemplate' => text }, names, seen);
logged('H no template', new Map<String, Object>{ 'vRecipient' => c.Id }, names, seen);
logged('I mute contact', new Map<String, Object>{ 'vTemplate' => text, 'vRecipient' => mute.Id, 'vRelated' => a.Id }, names, seen);
logged('J account recipient', new Map<String, Object>{ 'vTemplate' => text, 'vRecipient' => a.Id }, names, seen);
logged('K template fails', new Map<String, Object>{ 'vTemplate' => templates.get('Sb_Log_Bad'), 'vRecipient' => c.Id }, names, seen);
logged('L lead and account', new Map<String, Object>{ 'vTemplate' => text, 'vRecipient' => l.Id, 'vRelated' => a.Id }, names, seen);
for (EmailTemplate t : [SELECT DeveloperName, TimesUsed, LastUsedDate FROM EmailTemplate WHERE DeveloperName LIKE 'Sb_Log_%' ORDER BY DeveloperName]) {
    System.debug(t.DeveloperName + ' used ' + t.TimesUsed + ', dated ' + (t.LastUsedDate != null));
}
// next transaction
delete [SELECT Id FROM EmailTemplate WHERE DeveloperName LIKE 'Sb_Log_%'];
