// A record-triggered flow Send Email with a bad or missing recipient or related record, logged and not.
void created(String label, String mode, String recipient, String related) {
    Integer messages = [SELECT COUNT() FROM EmailMessage];
    Integer tasks = [SELECT COUNT() FROM Task];
    try {
        insert new Sb_Flow__c(Name = related, Mode__c = 'maillog_' + mode, Note__c = recipient);
        System.debug(label + ' saved');
    } catch (Exception e) {
        System.debug(label + ' ' + e.getTypeName() + ': ' + e.getMessage().replace('\r', '').replace('\n', '\\n').replaceAll('Error ID: [0-9()-]+( \\([0-9-]+\\))?', 'Error ID: x'));
    }
    System.debug(label + ' messages ' + ([SELECT COUNT() FROM EmailMessage] - messages) + ' tasks ' + ([SELECT COUNT() FROM Task] - tasks));
}

Account a = new Account(Name = 'Mail Log Account');
insert a;
Contact c = new Contact(LastName = 'Logged Contact', Email = 'sandbar-contact@example.com');
insert c;
Lead l = new Lead(LastName = 'Logged Lead', Company = 'Mail Log', Email = 'sandbar-lead@example.com');
insert l;
Contact bare = new Contact(LastName = 'No Email');
insert bare;
Contact gone = new Contact(LastName = 'Gone', Email = 'sandbar-gone@example.com');
insert gone;
delete gone;
created('K no email', 'recipient', bare.Id, 'x');
created('L bad id', 'recipient', 'abc', 'x');
created('M deleted contact', 'recipient', gone.Id, 'x');
created('N account as recipient', 'recipient', a.Id, 'x');
created('O missing related', 'address_related', null, '001000000000001AAA');
created('P no email beside address', 'address_recipient', bare.Id, 'x');
created('Q bad related', 'address_related', null, 'abc');
created('R lead and account', 'recipient_related', l.Id, a.Id);
created('S contact related', 'address_related', null, c.Id);
created('T not logged, recipient and related', 'unlogged_recipient_related', c.Id, a.Id);
created('U not logged, address and related', 'unlogged_address_related', null, a.Id);
created('V not logged, recipient', 'unlogged_recipient', c.Id, 'x');
