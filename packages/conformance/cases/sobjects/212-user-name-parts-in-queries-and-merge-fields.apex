// switch: middleNames, nameSuffixes
// Which Name of a User with a MiddleName or a Suffix does a query filter and group by, and which one does a merge field print?
insert new Contact(FirstName = 'Charles', LastName = 'Babbage');
// next transaction
User make(Integer n, String first, String middle, String suffix) {
    return new User(
        Username = 'sb.name.query.' + n + '.' + UserInfo.getOrganizationId() + '@example.sb',
        Alias = 'sbnq' + n,
        Email = 'sb@example.com',
        FirstName = first,
        MiddleName = middle,
        Suffix = suffix,
        LastName = 'Lovelace',
        TimeZoneSidKey = 'America/Los_Angeles',
        LocaleSidKey = 'en_US',
        LanguageLocaleKey = 'en_US',
        EmailEncodingKey = 'UTF-8',
        IsActive = false,
        ProfileId = [SELECT Id FROM Profile WHERE Name = 'Standard Platform User'].Id
    );
}
Savepoint before = Database.setSavepoint();
List<User> rows = new List<User>{ make(1, 'Ada', 'Byron', 'Jr.'), make(2, null, null, 'Jr.') };
insert rows;
for (String name : new String[]{ 'Ada Lovelace', 'Ada Byron Lovelace', 'Ada Byron Lovelace Jr.', 'Lovelace', 'Lovelace Jr.' }) {
    System.debug(name + ' ' + [SELECT COUNT() FROM User WHERE Id IN :rows AND Name = :name]);
}
System.debug('like ' + [SELECT COUNT() FROM User WHERE Id IN :rows AND Name LIKE '%Byron%']);
for (AggregateResult r : [SELECT Name, COUNT(Id) n FROM User WHERE Id IN :rows GROUP BY Name ORDER BY Name]) {
    System.debug('group ' + r.get('Name') + ' ' + r.get('n'));
}
List<EmailTemplate> templates = new List<EmailTemplate>{
    new EmailTemplate(Name = 'Sb name', DeveloperName = 'Sb_NameParts', TemplateType = 'text', IsActive = true, FolderId = UserInfo.getUserId(), Subject = '{!User.Name}', Body = '{!User.Name}|{!User.FirstName}|{!User.LastName}'),
    new EmailTemplate(Name = 'Sb light name', DeveloperName = 'Sb_NamePartsLight', TemplateType = 'custom', UiType = 'SFX', IsActive = true, FolderId = UserInfo.getUserId(), Subject = '{{{Recipient.Name}}}', HtmlValue = '<p>{{{Recipient.Name}}}|{{{Recipient.LastName}}}</p>')
};
insert templates;
List<Id> recipients = new List<Id>{ rows[0].Id, rows[1].Id, null, [SELECT Id FROM Contact WHERE LastName = 'Babbage' LIMIT 1].Id };
for (Integer n = 0; n < recipients.size(); n++) {
    for (EmailTemplate t : templates) {
        if (t.UiType == 'SFX' && n > 1) continue;
        try {
            Messaging.SingleEmailMessage m = Messaging.renderStoredEmailTemplate(t.Id, recipients[n], null);
            System.debug(t.DeveloperName + ' ' + n + ' ' + m.getSubject() + ' // ' + (t.UiType == 'SFX' ? m.getHtmlBody() : m.getPlainTextBody()));
        } catch (Exception e) {
            System.debug(t.DeveloperName + ' ' + n + ' ' + e.getTypeName() + ' ' + e.getMessage());
        }
    }
}
Database.rollback(before);
