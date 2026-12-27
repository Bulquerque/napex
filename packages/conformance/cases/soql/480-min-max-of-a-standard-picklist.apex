// MIN and MAX of standard picklists, whose order is not the alphabet's: Case.Priority, Account.Rating and Opportunity.StageName.
Account hot = new Account(Name = 'mxs hot', Rating = 'Hot');
Account cold = new Account(Name = 'mxs cold', Rating = 'Cold');
Account warm = new Account(Name = 'mxs warm', Rating = 'Warm');
insert new List<Account>{ hot, cold, warm };
List<String> stages = new List<String>{ 'Prospecting', 'Closed Won', 'Qualification', 'Closed Lost', 'Needs Analysis' };
List<Opportunity> opps = new List<Opportunity>();
for (String stage : stages) opps.add(new Opportunity(Name = 'mxs', AccountId = hot.Id, StageName = stage, CloseDate = Date.newInstance(2031, 1, 1)));
opps.add(new Opportunity(Name = 'mxs', AccountId = cold.Id, StageName = 'Qualification', CloseDate = Date.newInstance(2031, 1, 1)));
insert opps;
insert new List<Case>{
    new Case(Subject = 'mxs', Priority = 'Low'),
    new Case(Subject = 'mxs', Priority = 'High'),
    new Case(Subject = 'mxs', Priority = 'Medium')
};
AggregateResult a = [SELECT MIN(Rating) lo, MAX(Rating) hi FROM Account WHERE Name LIKE 'mxs %'];
System.debug(a.get('lo'));
System.debug(a.get('hi'));
AggregateResult o = [SELECT MIN(StageName) lo, MAX(StageName) hi, MIN(Account.Rating) alo, MAX(Account.Rating) ahi, MIN(ForecastCategoryName) flo, MAX(ForecastCategoryName) fhi FROM Opportunity WHERE Name = 'mxs'];
System.debug(o.get('lo'));
System.debug(o.get('hi'));
System.debug(o.get('alo'));
System.debug(o.get('ahi'));
System.debug(o.get('flo'));
System.debug(o.get('fhi'));
AggregateResult c = [SELECT MIN(Priority) lo, MAX(Priority) hi FROM Case WHERE Subject = 'mxs'];
System.debug(c.get('lo'));
System.debug(c.get('hi'));
for (AggregateResult r : [SELECT AccountId, MIN(StageName) lo, MAX(StageName) hi FROM Opportunity WHERE Name = 'mxs' GROUP BY AccountId ORDER BY MAX(StageName)]) {
    System.debug(r.get('lo') + ' / ' + r.get('hi'));
}
