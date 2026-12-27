// EventBus.RetryableException thrown by anonymous Apex and caught by nothing.
System.debug('before');
throw new EventBus.RetryableException('nobody catches this');
