Account acc = new Account(Name = 'Acme', Type = 'Prospect', Phone = '123');
insert acc;
Opportunity opp = new Opportunity(Name = 'Deal', Type = 'New Customer', StageName = 'Prospecting', CloseDate = Date.newInstance(2030, 1, 1), AccountId = acc.Id);
insert opp;
Case cas = new Case(Subject = 'Broken', Type = 'Mechanical');
insert cas;
Sb_Parent__c par = new Sb_Parent__c(Name = 'Custom', Score__c = 1);
insert par;
insert new List<Task>{
  new Task(Subject = 'A-acc', WhatId = acc.Id),
  new Task(Subject = 'B-opp', WhatId = opp.Id),
  new Task(Subject = 'C-case', WhatId = cas.Id),
  new Task(Subject = 'D-custom', WhatId = par.Id),
  new Task(Subject = 'E-none')
};
String caseNumber = [SELECT CaseNumber FROM Case WHERE Id = :cas.Id].CaseNumber;

List<String> queries = new List<String>{
  'TYPEOF What WHEN Account THEN Name ELSE Name, Type END',
  'TYPEOF What WHEN Case THEN CaseNumber ELSE Name END',
  'TYPEOF What WHEN Account THEN Phone ELSE Id END',
  'TYPEOF What WHEN Account THEN Phone ELSE Type END',
  'TYPEOF What WHEN Account THEN Name, Type END'
};
for (String q : queries) {
  System.debug(q);
  for (Task t : Database.query('SELECT Subject, ' + q + ' FROM Task ORDER BY Subject')) {
    SObject p = t.getSObject('What');
    if (p == null) {
      System.debug(t.Subject + ' null');
      continue;
    }
    System.debug(t.Subject + ' ' + p.getSObjectType() + ' case=' + (p instanceof Case) + ' account=' + (p instanceof Account) + ' name=' + (p instanceof Name));
    for (String f : new List<String>{ 'Name', 'Type', 'CaseNumber', 'Phone' }) {
      try {
        Object v = p.get(f);
        System.debug(f + '=' + (v == caseNumber ? 'the case number' : String.valueOf(v)));
      } catch (Exception e) {
        System.debug(f + ' ' + e.getTypeName() + ' ' + e.getMessage());
      }
    }
    List<String> keys = new List<String>(p.getPopulatedFieldsAsMap().keySet());
    keys.sort();
    System.debug(keys);
    Map<String, Object> json = (Map<String, Object>) JSON.deserializeUntyped(JSON.serialize(p));
    System.debug(((Map<String, Object>) json.get('attributes')).get('type'));
  }
}
for (String q : new List<String>{
  'TYPEOF What WHEN Account THEN Name ELSE CaseNumber END',
  'TYPEOF What WHEN Account THEN Name ELSE Bogus__c END',
  'TYPEOF What WHEN Account THEN Name ELSE Account.Name END',
  'TYPEOF What WHEN Case THEN Name ELSE Name END'
}) {
  try {
    System.debug(q + ' ' + Database.query('SELECT Id, ' + q + ' FROM Task').size());
  } catch (Exception e) {
    System.debug(q + ' ' + e.getTypeName() + ' ' + e.getMessage());
  }
}
