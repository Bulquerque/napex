// Which records take put on a field the schema marks neither createable nor updateable: one built by JSON.deserialize against one built by new, on a base64 field and on others, of a read-only object and of a writeable one.
try {
  SObject r = (SObject)JSON.deserialize('{}', EventLogFile.class);
  r.put('LogFile', Blob.valueOf('abc'));
  System.debug('json LogFile ok ' + r.get('LogFile'));
} catch (Exception ex) {
  System.debug('json LogFile -> ' + ex.getTypeName() + ': ' + ex.getMessage());
}
try {
  SObject r = (SObject)JSON.deserialize('{}', EventLogFile.class);
  r.put('LogFile', 'abc');
  System.debug('json LogFile String ok ' + r.get('LogFile'));
} catch (Exception ex) {
  System.debug('json LogFile String -> ' + ex.getTypeName() + ': ' + ex.getMessage());
}
try {
  SObject r = (SObject)JSON.deserialize('{}', EventLogFile.class);
  r.put('LogDate', Date.today());
  System.debug('json LogDate ok ' + r.get('LogDate'));
} catch (Exception ex) {
  System.debug('json LogDate -> ' + ex.getTypeName() + ': ' + ex.getMessage());
}
try {
  SObject r = (SObject)JSON.deserialize('{}', EventLogFile.class);
  r.put('LogFileLength', 5);
  System.debug('json LogFileLength ok ' + r.get('LogFileLength'));
} catch (Exception ex) {
  System.debug('json LogFileLength -> ' + ex.getTypeName() + ': ' + ex.getMessage());
}
try {
  SObject r = (SObject)JSON.deserialize('{}', EventLogFile.class);
  r.put('EventType', 'Login');
  System.debug('json EventType ok ' + r.get('EventType'));
} catch (Exception ex) {
  System.debug('json EventType -> ' + ex.getTypeName() + ': ' + ex.getMessage());
}
try {
  SObject r = (SObject)JSON.deserialize('{}', EmailCapture.class);
  r.put('RawMessage', Blob.valueOf('abc'));
  System.debug('json RawMessage ok ' + r.get('RawMessage'));
} catch (Exception ex) {
  System.debug('json RawMessage -> ' + ex.getTypeName() + ': ' + ex.getMessage());
}
try {
  SObject r = new EmailCapture();
  r.put('RawMessage', Blob.valueOf('abc'));
  System.debug('new RawMessage ok ' + r.get('RawMessage'));
} catch (Exception ex) {
  System.debug('new RawMessage -> ' + ex.getTypeName() + ': ' + ex.getMessage());
}
try {
  SObject r = (SObject)JSON.deserialize('{}', Account.class);
  r.put('CreatedDate', Datetime.newInstanceGmt(2020, 1, 1));
  System.debug('json CreatedDate ok ' + r.get('CreatedDate'));
} catch (Exception ex) {
  System.debug('json CreatedDate -> ' + ex.getTypeName() + ': ' + ex.getMessage());
}
try {
  SObject r = (SObject)JSON.deserialize('{}', Account.class);
  r.put('IsDeleted', true);
  System.debug('json IsDeleted ok ' + r.get('IsDeleted'));
} catch (Exception ex) {
  System.debug('json IsDeleted -> ' + ex.getTypeName() + ': ' + ex.getMessage());
}
try {
  SObject r = (SObject)JSON.deserialize('{}', Sb_Child__c.class);
  r.put('Doubled__c', 5);
  System.debug('json Doubled ok ' + r.get('Doubled__c'));
} catch (Exception ex) {
  System.debug('json Doubled -> ' + ex.getTypeName() + ': ' + ex.getMessage());
}
try {
  SObject r = Schema.EventLogFile.SObjectType.newSObject();
  r.put('LogFile', Blob.valueOf('abc'));
  System.debug('newSObject ok');
} catch (Exception ex) {
  System.debug('newSObject -> ' + ex.getTypeName() + ': ' + ex.getMessage());
}
try {
  SObject r = (SObject)Type.forName('EventLogFile').newInstance();
  r.put('LogFile', Blob.valueOf('abc'));
  System.debug('newInstance ok');
} catch (Exception ex) {
  System.debug('newInstance -> ' + ex.getTypeName() + ': ' + ex.getMessage());
}
try {
  EventLogFile r = (EventLogFile)JSON.deserialize('{}', EventLogFile.class);
  r.put(EventLogFile.LogFile, Blob.valueOf('abc'));
  System.debug('token ok ' + (r.LogFile == Blob.valueOf('abc')));
  System.debug(r);
  System.debug(JSON.serialize(r));
} catch (Exception ex) {
  System.debug('token -> ' + ex.getTypeName() + ': ' + ex.getMessage());
}
try {
  SObject r = (SObject)JSON.deserialize('{"attributes":{"type":"EventLogFile"}}', SObject.class);
  r.put('LogFile', Blob.valueOf('abc'));
  System.debug('untyped ok');
} catch (Exception ex) {
  System.debug('untyped -> ' + ex.getTypeName() + ': ' + ex.getMessage());
}
try {
  SObject r = ((SObject)JSON.deserialize('{}', EventLogFile.class)).clone();
  r.put('LogFile', Blob.valueOf('abc'));
  System.debug('clone ok');
} catch (Exception ex) {
  System.debug('clone -> ' + ex.getTypeName() + ': ' + ex.getMessage());
}
