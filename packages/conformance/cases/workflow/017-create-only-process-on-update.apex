// The active process Sb_Wf_Process_New on Sb_Wf__c, which runs only when a record is created (TriggerType onCreateOnly) and makes a Task for a row of Code__c PROCNEW: a row updated to meet it, and saved again.
Sb_Wf__c later = new Sb_Wf__c(Name = 'later', Code__c = 'NOPROC');
insert later;
later.Code__c = 'PROCNEW';
update later;
System.debug('updated to meet ' + [SELECT COUNT() FROM Task WHERE WhatId = :later.Id]);
update later;
System.debug('saved again ' + [SELECT COUNT() FROM Task WHERE WhatId = :later.Id]);
