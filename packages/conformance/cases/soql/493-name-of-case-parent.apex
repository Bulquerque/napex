Case cas = new Case(Subject = 'Broken', Type = 'Mechanical');
insert cas;
insert new Task(Subject = 'T-case', WhatId = cas.Id);
insert new Event(Subject = 'E-case', WhatId = cas.Id, StartDateTime = Datetime.newInstanceGmt(2030, 1, 1, 10, 0, 0), DurationInMinutes = 30);
String caseNumber = [SELECT CaseNumber FROM Case WHERE Id = :cas.Id].CaseNumber;

System.debug(Schema.SObjectType.Case.fields.getMap().containsKey('name'));
try {
  System.debug(Database.query('SELECT Name FROM Case').size());
} catch (Exception e) {
  System.debug(e.getTypeName() + ' ' + e.getMessage());
}
try {
  System.debug(cas.get('Name'));
} catch (Exception e) {
  System.debug(e.getTypeName() + ' ' + e.getMessage());
}
Event ev = [SELECT What.Name, What.Type FROM Event WHERE Id != null];
System.debug(ev.What.Name == caseNumber);
System.debug(ev.What.Type);
System.debug(ev.What.getSObjectType());
System.debug(ev.What.get('Name') == caseNumber);
System.debug(ev.What instanceof Case);
Task t = [SELECT What.Name FROM Task];
System.debug(t.What.Name == caseNumber);
System.debug([SELECT COUNT() FROM Task WHERE What.Name = :caseNumber]);
System.debug([SELECT COUNT() FROM Task WHERE What.Type = 'Case']);
