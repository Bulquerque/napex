// A logged Send Email with a template: the merge fields a recipient and a related record fill, an HTML document and a template with no plain body.
delete [SELECT Id FROM EmailTemplate WHERE DeveloperName LIKE 'Sb_Mrg_%'];
Id me = UserInfo.getUserId();
insert new List<EmailTemplate>{
    new EmailTemplate(Name = 'Sb_Mrg_Text', DeveloperName = 'Sb_Mrg_Text', TemplateType = 'text', FolderId = me, IsActive = true, Subject = 'M {!Account.Name}', Body = '[{!Account.Name}|{!Account.Phone}|{!Contact.FirstName}|{!Lead.Company}|{!Opportunity.Name}]'),
    new EmailTemplate(Name = 'Sb_Mrg_Light', DeveloperName = 'Sb_Mrg_Light', TemplateType = 'custom', FolderId = me, IsActive = true, Subject = 'ML {{{Account.Name}}}', HtmlValue = '<p>[{{{Account.Phone}}}]</p>', UiType = 'SFX'),
    new EmailTemplate(Name = 'Sb_Mrg_Doc', DeveloperName = 'Sb_Mrg_Doc', TemplateType = 'custom', FolderId = me, IsActive = true, Subject = 'Doc', Body = 'plain', HtmlValue = '<html>\n<head><style>p { color: red; }</style></head>\n<body>\n<p>one &amp; two</p>\n</body>\n</html>'),
    new EmailTemplate(Name = 'Sb_Mrg_NoPlain', DeveloperName = 'Sb_Mrg_NoPlain', TemplateType = 'custom', FolderId = me, IsActive = true, Subject = 'NoPlain', HtmlValue = '<p>only html</p>')
};
// next transaction
String who(Id x, Map<Id, String> names) {
    return x == null ? 'null' : names.containsKey(x) ? names.get(x) : 'another ' + x.getSObjectType();
}
String flat(String s, String me, Map<Id, String> names) {
    if (s == null) return 'null';
    String out = s.replace('\u00a0', 'NBSP').replaceAll('https://[^"]+/servlet/servlet\\.ImageServer\\?oid=00D\\w{12}&esid=018\\w{12}&from=int', 'TRACKER').replace('\r', '\\r').replace('\n', '\\n').replaceAll('(?i)' + me, 'me');
    for (Id i : names.keySet()) out = out.replace(i, names.get(i)).replace(String.valueOf(i).left(15), names.get(i));
    return out;
}
String named(String s, Map<Id, String> names) {
    for (Id i : names.keySet()) s = s.replace(i, names.get(i)).replace(String.valueOf(i).left(15), names.get(i));
    return s;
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
    for (Task t : [SELECT Id, Subject, Status, Priority, TaskSubtype, IsClosed, WhoId, WhatId, OwnerId, ActivityDate, Description FROM Task WHERE Id NOT IN :seen AND TaskSubtype = 'Email' ORDER BY Subject]) {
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
Map<Id, String> names = new Map<Id, String>{ a.Id => 'the account', other.Id => 'the other account', c.Id => 'the contact', lone.Id => 'the lone contact', l.Id => 'the lead', o.Id => 'the opportunity', UserInfo.getUserId() => 'me' };
Map<String, Id> templates = new Map<String, Id>();
for (EmailTemplate t : [SELECT Id, DeveloperName FROM EmailTemplate WHERE DeveloperName LIKE 'Sb_Mrg_%']) {
    templates.put(t.DeveloperName, t.Id);
    names.put(t.Id, t.DeveloperName);
}
Id text = templates.get('Sb_Mrg_Text');
Set<Id> seen = new Set<Id>();
logged('A other account', new Map<String, Object>{ 'vTemplate' => text, 'vRecipient' => c.Id, 'vRelated' => other.Id }, names, seen);
logged('B opportunity', new Map<String, Object>{ 'vTemplate' => text, 'vRecipient' => c.Id, 'vRelated' => o.Id }, names, seen);
logged('D lightning', new Map<String, Object>{ 'vTemplate' => templates.get('Sb_Mrg_Light'), 'vRecipient' => c.Id }, names, seen);
logged('E document', new Map<String, Object>{ 'vTemplate' => templates.get('Sb_Mrg_Doc'), 'vRecipient' => c.Id }, names, seen);
logged('F no plain body', new Map<String, Object>{ 'vTemplate' => templates.get('Sb_Mrg_NoPlain'), 'vRecipient' => c.Id }, names, seen);
for (Id who : new List<Id>{ c.Id, l.Id }) {
    try {
        Messaging.SingleEmailMessage m = Messaging.renderStoredEmailTemplate(text, who, null);
        System.debug('render ' + m.getSubject() + ' ' + m.getPlainTextBody());
    } catch (Exception e) {
        System.debug('render ' + e.getMessage());
    }
}
// next transaction
delete [SELECT Id FROM EmailTemplate WHERE DeveloperName LIKE 'Sb_Mrg_%'];
