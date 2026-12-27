// A second subscriber of the events of case tests/Tst_SvRetrySubscriber, which asks to be run again only for the kind `both`.
trigger Sb_RetryPeerTrg on Sb_Event2__e (after insert) {
    for (Sb_Event2__e e : Trigger.new) {
        if (e.Note__c == null || !e.Note__c.startsWith('sbre')) continue;
        Sb_Retry.seen.add('peer ' + e.Note__c.substringAfter('sbre ') + ' retries=' + EventBus.TriggerContext.currentContext().retries);
        if (e.Note__c.endsWith('both') && EventBus.TriggerContext.currentContext().retries < 2) throw new EventBus.RetryableException('second of both');
    }
}
