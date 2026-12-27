// The results no queueable can hold, alone or in a collection, typed or not: the refusal, and that a refused job counts.
delete [SELECT Id FROM Account WHERE Name LIKE 'Sb_Copy%'];
Database.Error error = Database.insert(new Account(), false).getErrors()[0];
Account gone = new Account(Name = 'Sb_Copy row');
insert gone;
Database.UpsertResult upserted = Database.upsert(new Account(Name = 'Sb_Copy row'), false);
Database.DeleteResult deleted = Database.delete(gone, false);
Database.SaveResult failed = Database.insert(new Account(), false);
List<Object> held = new List<Object>{
    error,
    upserted,
    deleted,
    new List<Object>{ error },
    new Map<String, Object>{ 'error' => error },
    new Set<Object>{ error },
    new List<Database.Error>{ error },
    new List<Database.Error>(),
    new List<Database.UpsertResult>(),
    new List<Database.DeleteResult>(),
    new Map<String, Database.Error>(),
    new Set<Database.Error>(),
    failed,
    new List<Database.SaveResult>(),
    new List<Database.SaveResult>{ failed }
};
for (Object value : held) {
    try {
        System.enqueueJob(new Sb_CopyHolder(value));
        System.debug('accepted');
    } catch (Exception e) {
        System.debug(e.getTypeName() + ' ' + e.getMessage());
    }
    System.debug(Limits.getQueueableJobs() + ' ' + Limits.getAsyncCalls());
}
delete [SELECT Id FROM Account WHERE Name LIKE 'Sb_Copy%'];
