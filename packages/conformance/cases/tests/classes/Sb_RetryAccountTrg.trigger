// EventBus.RetryableException thrown by a trigger that is on no event, gated on the accounts of case tests/Tst_SvRetrySubscriber.
trigger Sb_RetryAccountTrg on Account (before insert) {
    for (Account a : Trigger.new) {
        if (a.Name != null && a.Name.startsWith('Sbre trigger')) throw new EventBus.RetryableException('from an account trigger');
    }
}
