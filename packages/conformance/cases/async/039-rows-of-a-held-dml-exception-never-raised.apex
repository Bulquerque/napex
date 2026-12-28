// What a queueable reads from the rows of a DmlException that was constructed, never thrown or thrown by the script, and then queued with it.
delete [SELECT Id FROM Account WHERE Name LIKE 'Sb_HeldRows%'];
DmlException never = new DmlException('never thrown');
Exception thrown;
try {
    throw new DmlException('by hand');
} catch (Exception e) {
    thrown = e;
}
List<String> queued = new List<String>();
for (String ask : new List<String>{ 'num', 'index', 'id', 'message', 'code', 'type', 'fields' }) {
    queued.add('never ' + ask + ' ' + System.enqueueJob(new Sb_HeldRowsJob(never, ask)));
    queued.add('thrown ' + ask + ' ' + System.enqueueJob(new Sb_HeldRowsJob(thrown, ask)));
}
insert new Account(Name = 'Sb_HeldRows queued', Description = String.join(queued, '\n'));
// next transaction after 90 seconds
Map<String, String> wrote = new Map<String, String>();
for (Account a : [SELECT Name, Description FROM Account WHERE Name LIKE 'Sb_HeldRows 707%']) {
    wrote.put(a.Name.substringAfter(' '), a.Description);
}
for (String line : [SELECT Description FROM Account WHERE Name = 'Sb_HeldRows queued'].Description.split('\n')) {
    String id = line.substringAfterLast(' ');
    AsyncApexJob job = [SELECT Status, NumberOfErrors, ExtendedStatus FROM AsyncApexJob WHERE Id = :id];
    System.debug(line.substringBeforeLast(' ') + ' | ' + job.Status + ' ' + job.NumberOfErrors + ' ' + job.ExtendedStatus + ' | ' + wrote.get(id));
}
delete [SELECT Id FROM Account WHERE Name LIKE 'Sb_HeldRows%'];
