trigger Sb_NsOwnTrg on maxm__Sb_Ns__c (before insert) {
    for (Sb_Ns__c row : Trigger.new) System.debug('prefixed trigger: ' + row.Name + ' ' + row.Val__c);
}
