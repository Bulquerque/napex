trigger Sb_PlaceFutureTrg on Sb_Place__c (after insert) {
    Sb_PlaceFuture.fire();
    Sb_PlaceFuture.fireOnRows(Trigger.new);
}
