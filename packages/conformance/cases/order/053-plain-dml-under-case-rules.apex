// A Case that the active assignment rule Sb_Case_Assign matches, saved by DML that asks for no rule: insert, update and upsert, as a statement, with default DmlOptions and with useDefaultRule false.
Id me = UserInfo.getUserId();
Case plain = new Case(Subject = 'sb rules');
insert plain;
System.debug('insert keeps the owner ' + ([SELECT OwnerId FROM Case WHERE Id = :plain.Id].OwnerId == me));
plain.Priority = 'High';
update plain;
System.debug('update keeps the owner ' + ([SELECT OwnerId FROM Case WHERE Id = :plain.Id].OwnerId == me));
upsert plain;
System.debug('upsert keeps the owner ' + ([SELECT OwnerId FROM Case WHERE Id = :plain.Id].OwnerId == me));
Database.DmlOptions defaults = new Database.DmlOptions();
Case optioned = new Case(Subject = 'sb rules');
Database.insert(optioned, defaults);
System.debug('default options keep the owner ' + ([SELECT OwnerId FROM Case WHERE Id = :optioned.Id].OwnerId == me));
Database.DmlOptions off = new Database.DmlOptions();
off.assignmentRuleHeader.useDefaultRule = false;
Case refused = new Case(Subject = 'sb rules');
Database.insert(refused, off);
System.debug('useDefaultRule false keeps the owner ' + ([SELECT OwnerId FROM Case WHERE Id = :refused.Id].OwnerId == me));
