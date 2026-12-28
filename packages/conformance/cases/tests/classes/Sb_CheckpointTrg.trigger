// A subscriber that sets resume checkpoints, gated on the events of case tests/Tst_TriggerContextCheckpoint.
trigger Sb_CheckpointTrg on Sb_Event2__e (after insert) {
    List<Sb_Event2__e> mine = new List<Sb_Event2__e>();
    for (Sb_Event2__e e : Trigger.new) {
        if (e.Note__c != null && e.Note__c.startsWith('sbck')) mine.add(e);
    }
    if (!mine.isEmpty()) Sb_Checkpoint.run(mine);
}
