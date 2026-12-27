// A cursor carried to a later transaction by a queueable, over rows deleted, undeleted and changed since it was made.
List<Account> made = new List<Account>();
for (Integer i = 0; i < 5; i++) made.add(new Account(Name = 'Sblater-' + i, Site = 'in'));
insert made;
// next transaction
String query = 'SELECT Id, Name, Site FROM Account WHERE Name LIKE \'Sblater-%\' AND Site = \'in\' ORDER BY Name';
System.enqueueJob(new Sb_CursorLater(Database.getPaginationCursor(query), Database.getCursor(query)));
List<Account> rows = [SELECT Id, Name FROM Account WHERE Name LIKE 'Sblater-%' ORDER BY Name];
delete new List<Account>{ rows[0], rows[2] };
undelete rows[2];
rows[1].Site = 'out';
update rows[1];
// next transaction after 15 seconds
for (Contact c : [SELECT Description FROM Contact WHERE LastName = 'Sblater']) System.debug(c.Description);
AsyncApexJob job = [SELECT Status, ExtendedStatus FROM AsyncApexJob WHERE ApexClass.Name = 'Sb_CursorLater' ORDER BY CreatedDate DESC LIMIT 1];
System.debug(job.Status + ' ' + job.ExtendedStatus);
