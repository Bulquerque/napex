// switch: middleNames, nameSuffixes
User make(Integer n, String first, String middle, String suffix) {
    return new User(
        Username = 'sb.name.parts.' + n + '.' + UserInfo.getOrganizationId() + '@example.sb',
        Alias = 'sbnp' + n,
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
void show(List<User> rows) {
    Map<Id, User> found = new Map<Id, User>([SELECT Name, FirstName, MiddleName, Suffix, LastName FROM User WHERE Id IN :rows]);
    for (User row : rows) {
        User u = found.get(row.Id);
        System.debug(u.Name + '|' + u.FirstName + '|' + u.MiddleName + '|' + u.Suffix + '|' + u.LastName);
    }
}
Savepoint before = Database.setSavepoint();
List<User> rows = new List<User>{
    make(1, 'Ada', 'Byron', null),
    make(2, null, 'Byron', null),
    make(3, 'Ada', null, 'Jr.'),
    make(4, null, null, 'Jr.'),
    make(5, 'Ada', 'Byron', 'Jr.'),
    make(6, null, 'Byron', 'Jr.')
};
insert rows;
show(rows);
User full = new User(Id = rows[4].Id);
full.MiddleName = null;
update full;
show(new List<User>{ rows[4] });
full.MiddleName = 'Byron';
full.Suffix = null;
update full;
show(new List<User>{ rows[4] });
full.Suffix = 'III';
full.FirstName = null;
update full;
show(new List<User>{ rows[4] });
full.MiddleName = null;
full.Suffix = null;
update full;
show(new List<User>{ rows[4] });
Database.rollback(before);
