// The active process Sb_Wf_Process_New on Sb_Wf__c, which runs only when a record is created: a row that meets it on insert.
Sb_Wf__c met = new Sb_Wf__c(Name = 'met', Code__c = 'PROCNEW');
insert met;
System.debug('met on insert ' + [SELECT COUNT() FROM Task WHERE WhatId = :met.Id AND Subject = 'by create process']);
