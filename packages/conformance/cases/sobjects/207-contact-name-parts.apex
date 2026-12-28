// switch: middleNames, nameSuffixes
void show(List<Contact> rows) {
    Map<Id, Contact> found = new Map<Id, Contact>([SELECT Name, FirstName, MiddleName, Suffix, LastName FROM Contact WHERE Id IN :rows]);
    for (Contact row : rows) {
        Contact c = found.get(row.Id);
        System.debug(c.Name + '|' + c.FirstName + '|' + c.MiddleName + '|' + c.Suffix + '|' + c.LastName);
    }
}
List<Contact> rows = new List<Contact>{
    new Contact(FirstName = 'Ada', MiddleName = 'Byron', LastName = 'Lovelace'),
    new Contact(MiddleName = 'Byron', LastName = 'Lovelace'),
    new Contact(FirstName = 'Ada', Suffix = 'Jr.', LastName = 'Lovelace'),
    new Contact(Suffix = 'Jr.', LastName = 'Lovelace'),
    new Contact(FirstName = 'Ada', MiddleName = 'Byron', Suffix = 'Jr.', LastName = 'Lovelace'),
    new Contact(MiddleName = 'Byron', Suffix = 'Jr.', LastName = 'Lovelace'),
    new Contact(FirstName = 'Ada', LastName = 'Lovelace'),
    new Contact(LastName = 'Lovelace'),
    new Contact(Salutation = 'Dr.', FirstName = 'Ada', MiddleName = 'Byron', Suffix = 'Jr.', LastName = 'Lovelace'),
    new Contact(FirstName = '', MiddleName = '', Suffix = '', LastName = 'Lovelace'),
    new Contact(FirstName = ' Ada ', MiddleName = ' Byron ', Suffix = ' Jr. ', LastName = ' Lovelace ')
};
insert rows;
show(rows);

Contact full = new Contact(Id = rows[4].Id);
full.MiddleName = null;
update full;
show(new List<Contact>{ rows[4] });
full.MiddleName = 'Byron';
full.Suffix = null;
update full;
show(new List<Contact>{ rows[4] });
full.Suffix = 'III';
full.FirstName = null;
update full;
show(new List<Contact>{ rows[4] });
full.MiddleName = '';
full.Suffix = '';
update full;
show(new List<Contact>{ rows[4] });
update new Contact(Id = rows[7].Id, MiddleName = 'King', Suffix = 'Sr.');
show(new List<Contact>{ rows[7] });
update new Contact(Id = rows[0].Id, LastName = 'King');
show(new List<Contact>{ rows[0] });

for (Contact c : [SELECT Name FROM Contact WHERE Id IN :rows ORDER BY Name, CreatedDate, LastName]) {
    System.debug(c.Name);
}

Contact boss = new Contact(FirstName = 'Anne', MiddleName = 'Isabella', Suffix = 'II', LastName = 'Noel');
insert boss;
Contact report = new Contact(LastName = 'Report', ReportsToId = boss.Id);
insert report;
System.debug([SELECT ReportsTo.Name FROM Contact WHERE Id = :report.Id].ReportsTo.Name);

Contact longest = new Contact(FirstName = 'f'.repeat(40), MiddleName = 'm'.repeat(40), Suffix = 's'.repeat(40), LastName = 'l'.repeat(80));
insert longest;
String name = [SELECT Name FROM Contact WHERE Id = :longest.Id].Name;
System.debug(name.length());
System.debug(name);
try {
    insert new Contact(MiddleName = 'm'.repeat(41), LastName = 'Long');
} catch (DmlException e) {
    System.debug(e.getMessage());
}
try {
    insert new Contact(Suffix = 's'.repeat(41), LastName = 'Long');
} catch (DmlException e) {
    System.debug(e.getMessage());
}
