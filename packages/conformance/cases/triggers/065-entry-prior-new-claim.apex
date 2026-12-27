// An after-save flow that starts when a record is new or its state or time changed: the entry formula names $Record__Prior
Sb_Prior__c timed = new Sb_Prior__c(Name = 'n', Probe__c = 'claim', State__c = 'WAITING', At__c = Datetime.newInstanceGmt(2020, 1, 2, 3, 4, 5));
Sb_Prior__c untimed = new Sb_Prior__c(Name = 'n', Probe__c = 'claim', State__c = 'DONE');
Sb_Prior__c stateless = new Sb_Prior__c(Name = 'n', Probe__c = 'claim');
List<Sb_Prior__c> rows = new List<Sb_Prior__c>{ timed, untimed, stateless };
insert rows;
Map<Id, Sb_Prior__c> read = new Map<Id, Sb_Prior__c>([SELECT Hit__c FROM Sb_Prior__c WHERE Id IN :rows]);
for (Sb_Prior__c r : rows) {
    System.debug('insert ' + read.get(r.Id).Hit__c);
}
for (Sb_Prior__c r : rows) {
    r.Hit__c = null;
}
update rows;
read = new Map<Id, Sb_Prior__c>([SELECT Hit__c FROM Sb_Prior__c WHERE Id IN :rows]);
for (Sb_Prior__c r : rows) {
    System.debug('unchanged ' + read.get(r.Id).Hit__c);
}
timed.State__c = 'DONE';
untimed.At__c = Datetime.newInstanceGmt(2021, 1, 2, 3, 4, 5);
update rows;
read = new Map<Id, Sb_Prior__c>([SELECT Hit__c FROM Sb_Prior__c WHERE Id IN :rows]);
for (Sb_Prior__c r : rows) {
    System.debug('changed ' + read.get(r.Id).Hit__c);
}
