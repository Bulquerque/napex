// Which overload a merge result's id lists and their elements pick, as written types of List<Id> and List<String>.
String f(List<Id> x) { return 'ids'; }
String f(List<String> x) { return 'strings'; }
String g(Id x) { return 'id'; }
String g(String x) { return 'string'; }
Account master = new Account(Name = 'SbOvlMaster');
Account loser = new Account(Name = 'SbOvlLoser');
insert new List<Account>{ master, loser };
insert new Contact(LastName = 'Sb', AccountId = loser.Id);
Database.MergeResult merged = Database.merge(master, loser);
System.debug('merged ' + f(merged.getMergedRecordIds()) + ' ' + g(merged.getMergedRecordIds()[0]));
System.debug('related ' + f(merged.getUpdatedRelatedIds()) + ' ' + g(merged.getUpdatedRelatedIds()[0]));
System.debug('new ' + f(new List<Id>()) + ' ' + f(new List<String>()));
List<Id> ids = merged.getMergedRecordIds();
System.debug('as ids ' + f(ids) + ' ' + g(ids[0]) + ' ' + Sb_IdTypes.k(ids[0]));
Object boxed = merged.getMergedRecordIds();
System.debug('boxed ' + (boxed instanceof List<Id>) + ' ' + (boxed instanceof List<String>));
