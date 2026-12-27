// What a save's triggers see of a Decimal with a negative scale (cases/dml/997). Does nothing for a record another case saves.
trigger Dml_ScaleTrg on Sb_Entry__c (before insert, after insert, before update, after update) {
    for (Sb_Entry__c entry : Trigger.new) {
        if (entry.Name == 'scale-seen') {
            System.debug(Trigger.operationType + ' ' + entry.Amount__c + ' scale ' + entry.Amount__c.scale() + ' ' + JSON.serialize(new List<Object>{ entry.Amount__c }));
        }
    }
}
