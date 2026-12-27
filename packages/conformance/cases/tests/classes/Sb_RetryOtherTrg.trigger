// A subscriber of a second event type, gated on the events of case tests/Tst_SvRetryQueued.
trigger Sb_RetryOtherTrg on Sb_Event__e (after insert) {
    for (Sb_Event__e e : Trigger.new) {
        if (e.Note__c == null || !e.Note__c.startsWith('sbre')) continue;
        Sb_Retry.seen.add('other ' + e.Note__c.substringAfter('sbre ') + ' replay=' + e.ReplayId);
    }
}
