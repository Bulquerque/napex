// What a job that throws an exception it was queued with leaves of itself.
delete [SELECT Id FROM Account WHERE Name LIKE 'Sb_ThrowsHeld%'];
Map<String, Exception> made = Sb_Carried.make();
List<String> queued = new List<String>();
try {
    throw new Sb_CarriedException('thrown without a cause');
} catch (Exception e) {
    made.put('custom thrown alone', e);
}
made.put('custom over custom', new Sb_CarriedException('over', new Sb_CarriedException('under')));
made.put('custom over system', made.get('custom caused'));
made.put('illegal argument new', new IllegalArgumentException('never thrown'));
for (String key : new List<String>{ 'custom new', 'custom thrown', 'dml new', 'dml raised', 'math new', 'math raised', 'custom thrown alone', 'custom over custom', 'custom over system', 'illegal argument new' }) {
    queued.add(key + ':' + System.enqueueJob(new Sb_ThrowsHeld(made.get(key), false)));
}
queued.add('wrapped:' + System.enqueueJob(new Sb_ThrowsHeld(made.get('math raised'), true)));
queued.add('batch:' + Database.executeBatch(new Sb_ThrowsHeldBatch(made.get('math raised'))));
queued.add('batch custom:' + Database.executeBatch(new Sb_ThrowsHeldBatch(made.get('custom new'))));
insert new Account(Name = 'Sb_ThrowsHeld queued', Description = String.join(queued, '\n'));
// next transaction after 120 seconds
for (String line : [SELECT Description FROM Account WHERE Name = 'Sb_ThrowsHeld queued'].Description.split('\n')) {
    String id = line.substringAfter(':');
    AsyncApexJob job = [SELECT Status, NumberOfErrors, JobItemsProcessed, TotalJobItems, ExtendedStatus, CompletedDate FROM AsyncApexJob WHERE Id = :id];
    System.debug(line.substringBefore(':') + ' | ' + job.Status + ' ' + job.NumberOfErrors + ' ' + job.JobItemsProcessed + '/' + job.TotalJobItems + ' ' + job.ExtendedStatus + ' | completed ' + (job.CompletedDate != null));
}
System.debug([SELECT COUNT() FROM Account WHERE Name = 'Sb_ThrowsHeld wrote']);
System.debug([SELECT COUNT() FROM Account WHERE Name = 'Sb_ThrowsHeld finished']);
delete [SELECT Id FROM Account WHERE Name LIKE 'Sb_ThrowsHeld%'];
