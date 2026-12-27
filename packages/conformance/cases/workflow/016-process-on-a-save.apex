// The active process Sb_Wf_Process on Sb_Wf__c, which makes a Task for a row of Code__c PROC on every save: a row that meets it on insert, one that does not, and that one updated to meet it.
Sb_Wf__c met = new Sb_Wf__c(Name = 'met', Code__c = 'PROC');
insert met;
System.debug('met ' + [SELECT COUNT() FROM Task WHERE WhatId = :met.Id AND Subject = 'by process']);
update met;
System.debug('met, saved again ' + [SELECT COUNT() FROM Task WHERE WhatId = :met.Id AND Subject = 'by process']);
Sb_Wf__c unmet = new Sb_Wf__c(Name = 'unmet', Code__c = 'NOPROC');
insert unmet;
System.debug('unmet ' + [SELECT COUNT() FROM Task WHERE WhatId = :unmet.Id]);
unmet.Code__c = 'PROC';
update unmet;
System.debug('unmet, updated to meet ' + [SELECT COUNT() FROM Task WHERE WhatId = :unmet.Id AND Subject = 'by process']);
