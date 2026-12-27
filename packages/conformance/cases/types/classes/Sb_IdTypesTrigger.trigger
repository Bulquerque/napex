trigger Sb_IdTypesTrigger on Account (after insert, after update) {
    if (Trigger.new[0].Name.startsWith('SbIdTrig')) {
        for (Object key : Trigger.newMap.keySet()) System.debug('new map key ' + Sb_IdTypes.k(key));
        for (Id key : Trigger.newMap.keySet()) System.debug('new map key as id ' + Sb_IdTypes.k(key));
        System.debug('new row ' + Sb_IdTypes.k(Trigger.new[0].Id) + ' ' + Sb_IdTypes.k(Trigger.new[0].get('Id')) + ' ' + Sb_IdTypes.k(Trigger.newMap.values()[0].Id));
        if (Trigger.isUpdate) {
            for (Object key : Trigger.oldMap.keySet()) System.debug('old map key ' + Sb_IdTypes.k(key));
            System.debug('old row ' + Sb_IdTypes.k(Trigger.old[0].get('Id')));
        }
    }
}
