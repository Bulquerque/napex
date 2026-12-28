// Logs what a subscriber counts, gated on the events of case tests/Tst_JobCounts.
trigger Sb_JobCountsTrg on Sb_Event2__e (after insert) {
    for (Sb_Event2__e e : Trigger.new) {
        if (e.Note__c == null || !e.Note__c.startsWith('sbcount')) continue;
        String name = e.Note__c.substringAfter('sbcount ');
        Sb_JobCounts.read(name);
        if (name.startsWith('writes')) insert new Account(Name = 'Sb counts');
        if (name == 'writes retry' && EventBus.TriggerContext.currentContext().retries == 0) throw new EventBus.RetryableException('again');
        if (name == 'writes fail') throw new IllegalArgumentException('boom');
        if (name.startsWith('calling')) {
            Sb_JobCounts.log.add(Sb_JobCallout.callout());
            Sb_JobCounts.read(name + ' after');
        }
    }
}
