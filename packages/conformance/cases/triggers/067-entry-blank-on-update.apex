// A flow entry formula over blank text, picklist and Id fields of $Record and $Record__Prior on an update, probe by probe: yes where the flow started
List<Sb_Prior__c> rows = new List<Sb_Prior__c>{
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.text.isnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.text.isblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.text.eqempty'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.text.neempty'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.pick.isnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.pick.tblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.pick.eqempty'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.pick.pickempty'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.id.isnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.id.isblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.id.eqempty'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.id.neempty'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.memo.isnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.memo.isblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.mail.isnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.mail.isblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.phone.isnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.phone.isblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.site.isnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'r.site.isblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.text.isnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.text.isblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.text.eqempty'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.text.neempty'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.pick.isnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.pick.tblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.pick.eqempty'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.pick.pickempty'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.id.isnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.id.isblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.id.eqempty'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.id.neempty'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.memo.isnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.memo.isblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.mail.isnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.mail.isblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.phone.isnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.phone.isblank'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.site.isnull'),
    new Sb_Prior__c(Name = 'n', Probe__c = 'p.site.isblank')
};
insert rows;
for (Sb_Prior__c r : rows) {
    r.Name = 'm';
}
update rows;
Map<Id, Sb_Prior__c> read = new Map<Id, Sb_Prior__c>([SELECT Hit__c FROM Sb_Prior__c WHERE Id IN :rows]);
for (Sb_Prior__c r : rows) {
    System.debug(r.Probe__c + ' ' + read.get(r.Id).Hit__c);
}
