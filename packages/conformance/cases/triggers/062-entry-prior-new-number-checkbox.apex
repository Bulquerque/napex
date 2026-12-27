// A flow entry formula that names $Record__Prior while the record is new, probe by probe: yes where the flow started
List<Sb_Prior__c> rows = new List<Sb_Prior__c>{
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.blank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.isnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.eq0'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.ne0'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.noteq0'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.gt'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.lt'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.notgt'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.addblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.add1'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.blankv'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.same', Amount__c = 0),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.notsame', Amount__c = 0),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.differs', Amount__c = 0),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.bothnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.notbothnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.money'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.money0'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.rate'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'num.rate0'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'flag.isfalse'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'flag.istrue'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'flag.bare'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'flag.not'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'flag.differs'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'flag.same'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'flag.textof')
};
insert rows;
Map<Id, Sb_Prior__c> read = new Map<Id, Sb_Prior__c>([SELECT Hit__c FROM Sb_Prior__c WHERE Id IN :rows]);
for (Sb_Prior__c r : rows) {
    System.debug(r.Probe__c + ' ' + read.get(r.Id).Hit__c);
}
