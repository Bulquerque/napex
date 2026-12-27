// A flow Send Email that logs nothing and has a recipientId but no address: what the org answers for each kind of Id.
void created(String label, String recipient) {
    Integer before = Limits.getEmailInvocations();
    try {
        insert new Sb_Flow__c(Name = 'x', Mode__c = 'maillog_unlogged_recipient', Note__c = recipient);
        System.debug(label + ' saved, invocations ' + (Limits.getEmailInvocations() - before));
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName() + ': ' + e.getMessage().replace('\r', '').replace('\n', '\\n').replaceAll('Error ID: [0-9()-]+( \\([0-9-]+\\))?', 'Error ID: x'));
    }
}

Lead l = new Lead(LastName = 'Unlogged Lead', Company = 'Mail Log', Email = 'sandbar-lead@example.com');
insert l;
Account a = new Account(Name = 'Unlogged Account');
insert a;
created('lead', l.Id);
created('user', UserInfo.getUserId());
created('account', a.Id);
created('unknown contact', '003000000000001AAA');
created('unknown user', '005000000000001AAA');
created('not an id', 'abc');
System.debug('messages ' + [SELECT COUNT() FROM EmailMessage]);
