// A job that a finalizer enqueues with the FinalizerContext it was given, after a success and after each kind of failure, outside a test.
delete [SELECT Id FROM Account WHERE Name LIKE 'Sb_Held%'];
System.enqueueJob(new Sb_HeldParent('ok'));
System.enqueueJob(new Sb_HeldParent('custom'));
System.enqueueJob(new Sb_HeldParent('system'));
// next transaction after 60 seconds
for (Account a : [SELECT Name, Description FROM Account WHERE Name LIKE 'Sb_Held%' ORDER BY Name]) {
    System.debug(a.Name);
    System.debug(a.Description);
}
delete [SELECT Id FROM Account WHERE Name LIKE 'Sb_Held%'];
