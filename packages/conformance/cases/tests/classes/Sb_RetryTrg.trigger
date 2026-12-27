// A subscriber that asks to be run again, gated on the events of case tests/Tst_SvRetrySubscriber.
trigger Sb_RetryTrg on Sb_Event2__e (after insert) {
    List<Sb_Event2__e> mine = new List<Sb_Event2__e>();
    for (Sb_Event2__e e : Trigger.new) {
        if (e.Note__c != null && e.Note__c.startsWith('sbre')) mine.add(e);
    }
    if (!mine.isEmpty()) Sb_Retry.run(mine);
}
