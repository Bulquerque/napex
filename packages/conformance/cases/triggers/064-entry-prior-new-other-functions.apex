// A flow entry formula that names $Record__Prior while the record is new, probe by probe: yes where the flow started
List<Sb_Prior__c> rows = new List<Sb_Prior__c>{
    new Sb_Prior__c(Name = 'n', Probe__c = 'other.mail'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'other.phone'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'other.site'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'other.memo'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'other.kin'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'other.kinempty'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'other.kindiffers'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'other.id'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'other.name'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'other.owner'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'other.ownerdiffers'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'other.created'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'other.bareprior'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'fn.isnew'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'fn.notnew'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'fn.changed', Text__c = 'x'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'fn.unchanged', Text__c = 'x'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'fn.changedpick', State__c = 'WAITING'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'fn.changednull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'fn.pvsame', Text__c = 'x'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'fn.pvblank')
};
insert rows;
Map<Id, Sb_Prior__c> read = new Map<Id, Sb_Prior__c>([SELECT Hit__c FROM Sb_Prior__c WHERE Id IN :rows]);
for (Sb_Prior__c r : rows) {
    System.debug(r.Probe__c + ' ' + read.get(r.Id).Hit__c);
}
