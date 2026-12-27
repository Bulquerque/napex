// A flow entry formula that names $Record__Prior while the record is new, probe by probe: yes where the flow started
List<Sb_Prior__c> rows = new List<Sb_Prior__c>{
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.memo'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.mail'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.phone'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.site'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.kin'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.money'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.rate'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.at'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.day'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.clock'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.id'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.name'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.owner'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.created'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.rtext'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.rtextblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.rmail'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'isnull.rkin')
};
insert rows;
Map<Id, Sb_Prior__c> read = new Map<Id, Sb_Prior__c>([SELECT Hit__c FROM Sb_Prior__c WHERE Id IN :rows]);
for (Sb_Prior__c r : rows) {
    System.debug(r.Probe__c + ' ' + read.get(r.Id).Hit__c);
}
