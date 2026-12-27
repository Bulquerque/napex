// A flow entry formula that names $Record__Prior while the record is new, probe by probe: yes where the flow started
List<Sb_Prior__c> rows = new List<Sb_Prior__c>{
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.atblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.atsame', At__c = Datetime.newInstanceGmt(2020, 1, 2, 3, 4, 5)),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.atnotsame', At__c = Datetime.newInstanceGmt(2020, 1, 2, 3, 4, 5)),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.atdiffers', At__c = Datetime.newInstanceGmt(2020, 1, 2, 3, 4, 5)),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.atgt', At__c = Datetime.newInstanceGmt(2020, 1, 2, 3, 4, 5)),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.atnotgt', At__c = Datetime.newInstanceGmt(2020, 1, 2, 3, 4, 5)),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.atboth'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.atnotboth'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.dayblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.daysame', Day__c = Date.newInstance(2020, 1, 2)),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.daynotsame', Day__c = Date.newInstance(2020, 1, 2)),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.daydiffers', Day__c = Date.newInstance(2020, 1, 2)),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.daygt', Day__c = Date.newInstance(2020, 1, 2)),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.daynotgt', Day__c = Date.newInstance(2020, 1, 2)),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.dayboth'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.daynotboth'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.clockblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.clocksame', Clock__c = Time.newInstance(3, 4, 5, 0)),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.clocknotsame', Clock__c = Time.newInstance(3, 4, 5, 0)),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.clockdiffers', Clock__c = Time.newInstance(3, 4, 5, 0)),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.clockgt', Clock__c = Time.newInstance(3, 4, 5, 0)),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.clocknotgt', Clock__c = Time.newInstance(3, 4, 5, 0)),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.clockboth'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'when.clocknotboth')
};
insert rows;
Map<Id, Sb_Prior__c> read = new Map<Id, Sb_Prior__c>([SELECT Hit__c FROM Sb_Prior__c WHERE Id IN :rows]);
for (Sb_Prior__c r : rows) {
    System.debug(r.Probe__c + ' ' + read.get(r.Id).Hit__c);
}
