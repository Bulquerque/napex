// An AccessLevel, a SaveResult and its sibling results held by a queueable, a batch and a stateful batch, with what the enqueuer sees of the same values.
delete [SELECT Id FROM Account WHERE Name LIKE 'Sb_Copy%'];
Sb_CopyValues values = new Sb_CopyValues();
for (String line : values.show()) {
    System.debug(line);
}
System.enqueueJob(new Sb_CopyQueueable(values));
Database.executeBatch(new Sb_CopyBatch(values), 1);
Database.executeBatch(new Sb_CopyStateful(values), 1);
// next transaction after 90 seconds
for (Account a : [SELECT Name, Description FROM Account WHERE Name LIKE 'Sb_Copy %' AND Name != 'Sb_Copy row' ORDER BY Name, CreatedDate]) {
    System.debug(a.Name);
    System.debug(a.Description);
}
delete [SELECT Id FROM Account WHERE Name LIKE 'Sb_Copy%'];
