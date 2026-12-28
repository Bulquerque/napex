// Logs the callout limit a subscriber sees, gated on the events of case tests/Tst_JobCalloutLimits.
trigger Sb_CalloutLimitTrg on Sb_Event2__e (after insert) {
    for (Sb_Event2__e e : Trigger.new) {
        if (e.Note__c == null || !e.Note__c.startsWith('sblimit')) continue;
        Sb_CalloutLimit.read(e.Note__c.substringAfter('sblimit '));
    }
}
