// switch: middleNames, nameSuffixes
void show(List<Lead> rows) {
    Map<Id, Lead> found = new Map<Id, Lead>([SELECT Name, FirstName, MiddleName, Suffix, LastName FROM Lead WHERE Id IN :rows]);
    for (Lead row : rows) {
        Lead l = found.get(row.Id);
        System.debug(l.Name + '|' + l.FirstName + '|' + l.MiddleName + '|' + l.Suffix + '|' + l.LastName);
    }
}
List<Lead> rows = new List<Lead>{
    new Lead(Company = 'Sb', FirstName = 'Ada', MiddleName = 'Byron', LastName = 'Lovelace'),
    new Lead(Company = 'Sb', MiddleName = 'Byron', LastName = 'Lovelace'),
    new Lead(Company = 'Sb', FirstName = 'Ada', Suffix = 'Jr.', LastName = 'Lovelace'),
    new Lead(Company = 'Sb', Suffix = 'Jr.', LastName = 'Lovelace'),
    new Lead(Company = 'Sb', FirstName = 'Ada', MiddleName = 'Byron', Suffix = 'Jr.', LastName = 'Lovelace'),
    new Lead(Company = 'Sb', MiddleName = 'Byron', Suffix = 'Jr.', LastName = 'Lovelace'),
    new Lead(Company = 'Sb', Salutation = 'Dr.', FirstName = 'Ada', MiddleName = 'Byron', Suffix = 'Jr.', LastName = 'Lovelace')
};
insert rows;
show(rows);

Lead full = new Lead(Id = rows[4].Id);
full.MiddleName = null;
update full;
show(new List<Lead>{ rows[4] });
full.MiddleName = 'Byron';
full.Suffix = null;
update full;
show(new List<Lead>{ rows[4] });
full.Suffix = 'III';
full.FirstName = null;
update full;
show(new List<Lead>{ rows[4] });
full.MiddleName = null;
full.Suffix = null;
update full;
show(new List<Lead>{ rows[4] });

Database.LeadConvert convert = new Database.LeadConvert();
convert.setLeadId(rows[6].Id);
convert.setDoNotCreateOpportunity(true);
convert.setConvertedStatus([SELECT MasterLabel FROM LeadStatus WHERE IsConverted = true LIMIT 1].MasterLabel);
Database.LeadConvertResult result = Database.convertLead(convert);
Contact made = [SELECT Name, Salutation, FirstName, MiddleName, Suffix, LastName FROM Contact WHERE Id = :result.getContactId()];
System.debug(made.Name + '|' + made.Salutation + '|' + made.FirstName + '|' + made.MiddleName + '|' + made.Suffix + '|' + made.LastName);
