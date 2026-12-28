// switch: middleNames, nameSuffixes
Account a = new Account(Name = 'Sb Names');
insert a;
Contact c = new Contact(FirstName = 'Ada', MiddleName = 'Byron', Suffix = 'Jr.', LastName = 'Lovelace', AccountId = a.Id);
insert c;
Lead l = new Lead(Company = 'Sb', FirstName = 'Grace', MiddleName = 'Brewster', Suffix = 'III', LastName = 'Hopper');
insert l;
insert new Case(ContactId = c.Id);
insert new List<Task>{ new Task(Subject = 'contact', WhoId = c.Id), new Task(Subject = 'lead', WhoId = l.Id) };
System.debug([SELECT Contact.Name FROM Case WHERE ContactId = :c.Id].Contact.Name);
for (Task t : [SELECT Who.Name FROM Task WHERE WhoId = :c.Id OR WhoId = :l.Id ORDER BY Subject]) {
    System.debug(t.Who.Name);
}
for (Contact child : [SELECT Id, (SELECT Name FROM Contacts) FROM Account WHERE Id = :a.Id].Contacts) {
    System.debug(child.Name);
}
