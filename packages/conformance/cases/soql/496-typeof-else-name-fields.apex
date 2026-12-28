// TYPEOF ... ELSE with each field of the Name object, by the type of the parent.
Account acc = new Account(Name = 'Sb Else', Type = 'Prospect', Phone = '123');
insert acc;
Contact con = new Contact(FirstName = 'Ada', LastName = 'Byron', Title = 'Countess', Email = 'ada@example.com', Phone = '456', AccountId = acc.Id);
insert con;
Lead led = new Lead(FirstName = 'Grace', LastName = 'Hopper', Company = 'Navy', Title = 'Admiral', Email = 'grace@example.com', Phone = '789');
insert led;
Opportunity opp = new Opportunity(Name = 'Sb Deal', StageName = 'Prospecting', CloseDate = Date.newInstance(2030, 1, 1), AccountId = acc.Id);
insert opp;
Case cas = new Case(Subject = 'Sb Broken');
insert cas;
String caseNumber = [SELECT CaseNumber FROM Case WHERE Id = :cas.Id].CaseNumber;
insert new List<Task>{
  new Task(Subject = 'A-account', WhatId = acc.Id),
  new Task(Subject = 'B-opportunity', WhatId = opp.Id),
  new Task(Subject = 'C-case', WhatId = cas.Id),
  new Task(Subject = 'D-contact', WhoId = con.Id),
  new Task(Subject = 'E-lead', WhoId = led.Id)
};
Sb_Parent__c par = new Sb_Parent__c(Name = 'Sb Custom', Score__c = 1);
insert par;
Campaign cam = new Campaign(Name = 'Sb Campaign');
insert cam;
insert new List<Task>{ new Task(Subject = 'F-custom', WhatId = par.Id), new Task(Subject = 'G-campaign', WhatId = cam.Id) };
List<String> fields = new List<String>{ 'Id', 'Name', 'Type', 'FirstName', 'LastName', 'Title', 'Email', 'Phone', 'NameOrAlias', 'Alias', 'Username', 'IsActive', 'ProfileId', 'UserRoleId', 'RecordTypeId', 'LastViewedDate', 'LastReferencedDate' };
User me = [SELECT Id, Name, FirstName, LastName, Title, Email, Phone, Alias, Username, IsActive, ProfileId, UserRoleId FROM User WHERE Id = :UserInfo.getUserId()];
Set<String> secret = new Set<String>{ 'Id', 'ProfileId', 'UserRoleId', 'RecordTypeId', 'LastViewedDate', 'LastReferencedDate' };
for (List<String> source : new List<List<String>>{
  new List<String>{ 'What', 'Campaign', 'FROM Task WHERE Subject IN (\'A-account\', \'B-opportunity\', \'C-case\') ORDER BY Subject', 'Task' },
  new List<String>{ 'What', 'Account', 'FROM Task WHERE Subject IN (\'F-custom\', \'G-campaign\') ORDER BY Subject', 'Task' },
  new List<String>{ 'Who', 'Lead', 'FROM Task WHERE Subject = \'D-contact\'', 'Task' },
  new List<String>{ 'Who', 'Contact', 'FROM Task WHERE Subject = \'E-lead\'', 'Task' },
  new List<String>{ 'Owner', 'Group', 'FROM Case', 'Case' }
}) {
  String relationship = source[0];
  for (String f : fields) {
    if (relationship == 'Owner' && (f == 'LastViewedDate' || f == 'LastReferencedDate')) continue;
    try {
      for (SObject row : Database.query('SELECT TYPEOF ' + relationship + ' WHEN ' + source[1] + ' THEN Name ELSE ' + f + ' END ' + source[2])) {
        SObject p = row.getSObject(relationship);
        Object v = p.get(f);
        String shown = v == null ? 'null' : v == caseNumber ? 'the case number' : String.valueOf(v);
        if (relationship == 'Owner' && f != 'Type') {
          shown = v == null ? 'null' : (f == 'NameOrAlias' ? (v == me.Name ? 'the user name' : v == me.Alias ? 'the user alias' : 'another value') : (f == 'RecordTypeId' || f.startsWith('Last') && f != 'LastName') ? 'set' : (v == me.get(f) ? 'the user' : 'another value'));
        } else if (v != null && secret.contains(f)) {
          shown = 'set';
        }
        List<String> keys = new List<String>(p.getPopulatedFieldsAsMap().keySet());
        keys.sort();
        System.debug(relationship + ' ' + source[1] + ' ' + f + '=' + shown + ' ' + keys);
      }
    } catch (Exception e) {
      System.debug(relationship + ' ' + f + ' ' + e.getTypeName() + ': ' + e.getMessage());
    }
  }
}
// next transaction
String caseNumber = [SELECT CaseNumber FROM Case WHERE Subject = 'Sb Broken'].CaseNumber;
for (String path : new List<String>{ 'What.Phone', 'What.Username', 'What.IsActive', 'What.NameOrAlias', 'Who.Phone', 'Who.Email', 'Who.FirstName', 'Who.Title', 'Who.Username', 'Who.IsActive', 'Who.NameOrAlias' }) {
  try {
    List<String> shown = new List<String>();
    for (Task t : Database.query('SELECT Subject, ' + path + ' FROM Task ORDER BY Subject')) {
      SObject p = t.getSObject(path.substringBefore('.'));
      Object v = p == null ? null : p.get(path.substringAfter('.'));
      shown.add(t.Subject + ':' + (p == null ? 'none' : v == caseNumber ? 'the case number' : String.valueOf(v)));
    }
    System.debug('dotted ' + path + ' ' + String.join(shown, ', '));
    System.debug('where ' + path + ' ' + (path.endsWith('IsActive') ? Database.query('SELECT Id FROM Task WHERE ' + path + ' = false').size() : Database.query('SELECT Id FROM Task WHERE ' + path + ' != null').size()));
  } catch (Exception e) {
    System.debug(path + ' ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
// next transaction
insert new Group(Name = 'Sb Else Queue', DeveloperName = 'Sb_Else_Queue', Type = 'Queue');
insert new QueueSobject(QueueId = [SELECT Id FROM Group WHERE DeveloperName = 'Sb_Else_Queue'].Id, SobjectType = 'Case');
// next transaction
insert new Case(Subject = 'queued', OwnerId = [SELECT Id FROM Group WHERE DeveloperName = 'Sb_Else_Queue'].Id);
for (String f : new List<String>{ 'Name', 'Type', 'FirstName', 'LastName', 'Title', 'Email', 'Phone', 'NameOrAlias', 'Alias', 'Username', 'IsActive', 'ProfileId', 'UserRoleId', 'RecordTypeId' }) {
  try {
    for (Case c : Database.query('SELECT TYPEOF Owner WHEN User THEN Name ELSE ' + f + ' END FROM Case WHERE Subject = \'queued\'')) {
      SObject p = c.getSObject('Owner');
      System.debug('queue ' + f + '=' + p.get(f));
    }
  } catch (Exception e) {
    System.debug('queue ' + f + ' ' + e.getTypeName() + ': ' + e.getMessage());
  }
}
// next transaction
delete [SELECT Id FROM Case WHERE Subject = 'queued'];
// next transaction
delete [SELECT Id FROM Group WHERE DeveloperName = 'Sb_Else_Queue'];
