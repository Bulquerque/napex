Account acc = new Account(Name = 'Acme', Type = 'Prospect', Phone = '123');
insert acc;
Case cas = new Case(Subject = 'Broken', Type = 'Mechanical');
insert cas;
insert new List<Task>{ new Task(Subject = 'A-acc', WhatId = acc.Id), new Task(Subject = 'B-case', WhatId = cas.Id) };
insert new List<Event>{
  new Event(Subject = 'A-acc', WhatId = acc.Id, StartDateTime = Datetime.newInstanceGmt(2030, 1, 1, 10, 0, 0), DurationInMinutes = 30),
  new Event(Subject = 'B-case', WhatId = cas.Id, StartDateTime = Datetime.newInstanceGmt(2030, 1, 1, 12, 0, 0), DurationInMinutes = 30)
};

for (String sobjectName : new List<String>{ 'Task', 'Event' }) {
  for (SObject row : Database.query('SELECT Subject, What.Name FROM ' + sobjectName + ' ORDER BY Subject')) {
    SObject p = row.getSObject('What');
    System.debug(sobjectName + ' ' + row.get('Subject') + ' ' + p.getSObjectType());
    for (String f : new List<String>{ 'Type', 'Phone', 'CaseNumber', 'Bogus__c' }) {
      try {
        System.debug(f + '=' + p.get(f));
      } catch (Exception e) {
        System.debug(f + ' ' + e.getTypeName() + ' ' + e.getMessage());
      }
    }
  }
}
for (String q : new List<String>{
  'SELECT What.CaseNumber FROM Task',
  'SELECT What.CaseNumber FROM Event',
  'SELECT Id FROM Task WHERE What.CaseNumber != null',
  'SELECT Id FROM Task ORDER BY What.CaseNumber'
}) {
  try {
    System.debug(q + ' ' + Database.query(q).size());
  } catch (Exception e) {
    System.debug(q + ' ' + e.getTypeName() + ' ' + e.getMessage());
  }
}
