// What a save's triggers see of a Decimal with a negative scale in fields with decimal places (cases/dml/997). Does nothing for a record another case saves.
trigger Dml_ScaleDecimalsTrg on Sb_Hist__c (before insert, after insert, before update, after update) {
    for (Sb_Hist__c row : Trigger.new) {
        if (row.Name == 'scale-seen') {
            for (Decimal d : new List<Decimal>{ row.Amount__c, row.Money__c, row.Rate__c }) {
                System.debug(Trigger.operationType + ' ' + d + ' scale ' + d.scale());
            }
        }
    }
}
