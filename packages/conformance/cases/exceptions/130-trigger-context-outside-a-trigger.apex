// EventBus.TriggerContext.currentContext() where no event trigger runs.
try {
    EventBus.TriggerContext c = EventBus.TriggerContext.currentContext();
    System.debug(c == null);
    System.debug(c.retries);
    System.debug(c.lastError);
} catch (Exception e) {
    System.debug(e.getTypeName() + ': ' + e.getMessage());
}
