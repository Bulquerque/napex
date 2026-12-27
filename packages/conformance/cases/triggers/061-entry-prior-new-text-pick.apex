// A flow entry formula that names $Record__Prior while the record is new, probe by probe: yes where the flow started
List<Sb_Prior__c> rows = new List<Sb_Prior__c>{
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.blank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.isnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.eqempty'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.neempty'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.eqx'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.nex'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.noteqx'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.len0'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.concat'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.blankv'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.contains'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.begins'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.same', Text__c = 'x'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.notsame', Text__c = 'x'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.differs', Text__c = 'x'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.bothnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.notbothnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'text.nullsdiffer'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'pick.tblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'pick.tnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'pick.tempty'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'pick.tsame', State__c = 'WAITING'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'pick.tnotsame', State__c = 'WAITING'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'pick.pval'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'pick.npval'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'pick.mblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'pick.mincl')
};
insert rows;
Map<Id, Sb_Prior__c> read = new Map<Id, Sb_Prior__c>([SELECT Hit__c FROM Sb_Prior__c WHERE Id IN :rows]);
for (Sb_Prior__c r : rows) {
    System.debug(r.Probe__c + ' ' + read.get(r.Id).Hit__c);
}
