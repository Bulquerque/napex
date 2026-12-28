// The text a logged Send Email reads out of a template's HTML body: which tags, entities, spaces and line breaks it keeps.
delete [SELECT Id FROM EmailTemplate WHERE DeveloperName LIKE 'Sb_Form_%'];
Id me = UserInfo.getUserId();
insert new List<EmailTemplate>{
    new EmailTemplate(Name = 'Sb_Form_HP', DeveloperName = 'Sb_Form_HP', TemplateType = 'custom', FolderId = me, IsActive = true, Subject = 'HP', HtmlValue = '<p>a</p><p>b</p>'),
    new EmailTemplate(Name = 'Sb_Form_HBr', DeveloperName = 'Sb_Form_HBr', TemplateType = 'custom', FolderId = me, IsActive = true, Subject = 'HBr', HtmlValue = 'x<br>y<br/>z'),
    new EmailTemplate(Name = 'Sb_Form_HDiv', DeveloperName = 'Sb_Form_HDiv', TemplateType = 'custom', FolderId = me, IsActive = true, Subject = 'HDiv', HtmlValue = '<div>a</div>\n<div>b <a href="https://example.com/l">link</a></div>'),
    new EmailTemplate(Name = 'Sb_Form_HEnt', DeveloperName = 'Sb_Form_HEnt', TemplateType = 'custom', FolderId = me, IsActive = true, Subject = 'HEnt', HtmlValue = '<p>one &amp; two&nbsp;three &lt;four&gt;</p>'),
    new EmailTemplate(Name = 'Sb_Form_HList', DeveloperName = 'Sb_Form_HList', TemplateType = 'custom', FolderId = me, IsActive = true, Subject = 'HList', HtmlValue = '<h1>T</h1>\n<ul>\n  <li>i</li>\n  <li>j</li>\n</ul>'),
    new EmailTemplate(Name = 'Sb_Form_HSpace', DeveloperName = 'Sb_Form_HSpace', TemplateType = 'custom', FolderId = me, IsActive = true, Subject = 'HSpace', HtmlValue = '<p>  a   b\nc  </p>\n\n\n<p></p>\n<p>d</p>')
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

Contact c = new Contact(LastName = 'Formed', FirstName = 'Fia', Email = 'sandbar-contact@example.com');
insert c;
Map<Id, String> names = new Map<Id, String>{ c.Id => 'the contact', UserInfo.getUserId() => 'me' };
Map<String, Id> templates = new Map<String, Id>();
for (EmailTemplate t : [SELECT Id, DeveloperName FROM EmailTemplate WHERE DeveloperName LIKE 'Sb_Form_%']) {
    templates.put(t.DeveloperName, t.Id);
    names.put(t.Id, t.DeveloperName);
}
Set<Id> seen = new Set<Id>();
logged('HP', new Map<String, Object>{ 'vTemplate' => templates.get('Sb_Form_HP'), 'vRecipient' => c.Id }, names, seen);
logged('HBr', new Map<String, Object>{ 'vTemplate' => templates.get('Sb_Form_HBr'), 'vRecipient' => c.Id }, names, seen);
logged('HDiv', new Map<String, Object>{ 'vTemplate' => templates.get('Sb_Form_HDiv'), 'vRecipient' => c.Id }, names, seen);
logged('HEnt', new Map<String, Object>{ 'vTemplate' => templates.get('Sb_Form_HEnt'), 'vRecipient' => c.Id }, names, seen);
logged('HList', new Map<String, Object>{ 'vTemplate' => templates.get('Sb_Form_HList'), 'vRecipient' => c.Id }, names, seen);
logged('HSpace', new Map<String, Object>{ 'vTemplate' => templates.get('Sb_Form_HSpace'), 'vRecipient' => c.Id }, names, seen);
// next transaction
delete [SELECT Id FROM EmailTemplate WHERE DeveloperName LIKE 'Sb_Form_%'];
