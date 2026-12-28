// EventBus.TriggerContext.setResumeCheckpoint and getResumeCheckpoint in anonymous Apex, where no event trigger runs.
EventBus.TriggerContext c = EventBus.TriggerContext.currentContext();
System.debug(c.getResumeCheckpoint());
for (String replayId : new List<String>{ '1', 'abc', '', null }) {
    try {
        c.setResumeCheckpoint(replayId);
        System.debug('taken');
    } catch (Exception e) {
        System.debug(e.getTypeName() + ': ' + e.getMessage());
    }
    System.debug(c.getResumeCheckpoint());
}
