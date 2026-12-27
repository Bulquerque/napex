// Whether ids stay equal between two transactions (card 170 Q27).
ConnectApi.ExternalCredential e = ConnectApi.NamedCredentials.getExternalCredential('Sb_CredOrder');
insert new Sb_List__c(Name = 'sbcred', Note__c = e.id + ' ' + e.principals[0].id + ' ' + e.parameters[0].id + ' ' + e.customHeaders[0].id);
// next transaction
ConnectApi.ExternalCredential e = ConnectApi.NamedCredentials.getExternalCredential('Sb_CredOrder');
Sb_List__c kept = Sb_List__c.getInstance('sbcred');
System.debug(kept.Note__c == e.id + ' ' + e.principals[0].id + ' ' + e.parameters[0].id + ' ' + e.customHeaders[0].id);
delete kept;
