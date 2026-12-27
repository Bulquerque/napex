trigger Sb_LoadTrg on Sb_Stop__c (before insert, after insert, before update) {
    Sb_LoadLog.seen.add(Trigger.operationType.name() + ' ' + Trigger.new.size());
    List<Sb_Stop__c> again = new List<Sb_Stop__c>();
    for (Sb_Stop__c r : Trigger.new) {
        if (r.Mode__c == 'loadset' && Trigger.isBefore) {
            r.Score__c = 7;
        }
        if (r.Mode__c == 'loadadd' && Trigger.isBefore) {
            r.addError('Refused by the load trigger');
        }
        if (r.Mode__c == 'loadthrow' && Trigger.isBefore) {
            throw new IllegalArgumentException('Thrown by the load trigger');
        }
        if (r.Mode__c == 'loadafter' && Trigger.isAfter) {
            again.add(new Sb_Stop__c(Id = r.Id, Note__c = 'after'));
        }
    }
    if (!again.isEmpty()) {
        update again;
    }
}
