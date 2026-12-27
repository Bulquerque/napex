trigger Sb_NsBareTrg on Sb_Ns__c (after insert) {
    for (maxm__Sb_Ns__c row : Trigger.new) System.debug('bare trigger: ' + row.Name + ' ' + row.maxm__Val__c);
}
