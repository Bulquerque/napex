// What a number field keeps of a Decimal with a negative scale: currency, number and percent fields of scale 0 and more, saved, queried, written as JSON and aggregated.
Decimal big = Decimal.valueOf('1E2');
Decimal more = Decimal.valueOf('1.5E3');
void show(String label, SObject row, List<String> names) {
    for (String name : names) {
        Object v = row.get(name);
        System.debug(label + ' ' + name + ' ' + v + (v instanceof Decimal ? ' scale ' + ((Decimal) v).scale() : ''));
    }
    System.debug(label + ' json ' + JSON.serialize(row).substringAfter('"},').replaceAll('"Id":"[^"]*"', '"Id":"x"'));
}
void attempt(SObject row, String name, Object value) {
    try {
        row.put(name, value);
        System.debug('put ' + name + ' ' + row.get(name));
    } catch (Exception e) {
        System.debug('put ' + name + ' ' + e.getTypeName() + ': ' + e.getMessage());
    }
}
List<String> accountFields = new List<String>{ 'AnnualRevenue', 'Sb_Num__c' };
Account a = new Account(Name = 'scale', AnnualRevenue = big, Sb_Num__c = big);
show('memory', a, accountFields);
attempt(new Account(), 'NumberOfEmployees', big);
insert a;
show('after insert', a, accountFields);
show('queried', [SELECT AnnualRevenue, Sb_Num__c FROM Account WHERE Id = :a.Id], accountFields);
a.AnnualRevenue = more;
update a;
show('updated', [SELECT AnnualRevenue, Sb_Num__c FROM Account WHERE Id = :a.Id], accountFields);
System.debug('bound ' + [SELECT COUNT() FROM Account WHERE Id = :a.Id AND AnnualRevenue = :more]);
AggregateResult totals = [SELECT SUM(AnnualRevenue) s, MAX(AnnualRevenue) h, MIN(AnnualRevenue) l, AVG(AnnualRevenue) m FROM Account WHERE Id = :a.Id];
show('totals', totals, new List<String>{ 's', 'h', 'l', 'm' });

Opportunity o = new Opportunity(Name = 'scale', StageName = 'Prospecting', CloseDate = Date.newInstance(2024, 1, 1), Amount = big, Probability = Decimal.valueOf('5E1'));
insert o;
show('opportunity', [SELECT Amount, Probability, ExpectedRevenue FROM Opportunity WHERE Id = :o.Id], new List<String>{ 'Amount', 'Probability', 'ExpectedRevenue' });

Sb_Hist__c h = new Sb_Hist__c(Name = 'scale-seen', Amount__c = big, Money__c = big, Rate__c = Decimal.valueOf('1E1'));
insert h;
List<String> histFields = new List<String>{ 'Amount__c', 'Money__c', 'Rate__c' };
show('custom', h, histFields);
show('custom queried', [SELECT Amount__c, Money__c, Rate__c FROM Sb_Hist__c WHERE Id = :h.Id], histFields);
h.Amount__c = more;
update h;
show('custom updated', [SELECT Amount__c, Money__c, Rate__c FROM Sb_Hist__c WHERE Id = :h.Id], histFields);

Sb_Entry__c entry = new Sb_Entry__c(Name = 'scale-seen', Amount__c = big);
insert entry;
show('whole', entry, new List<String>{ 'Amount__c' });
show('whole queried', [SELECT Amount__c FROM Sb_Entry__c WHERE Id = :entry.Id], new List<String>{ 'Amount__c' });
entry.Amount__c = more;
update entry;
show('whole updated', [SELECT Amount__c FROM Sb_Entry__c WHERE Id = :entry.Id], new List<String>{ 'Amount__c' });
AggregateResult whole = [SELECT SUM(Amount__c) s FROM Sb_Entry__c WHERE Id = :entry.Id];
System.debug('whole sum ' + whole.get('s'));
try {
    insert new Account(Name = 'scale', AnnualRevenue = Decimal.valueOf('1E20'));
} catch (DmlException e) {
    System.debug(e.getDmlMessage(0));
}
try {
    insert new Sb_Hist__c(Amount__c = Decimal.valueOf('1E20'));
} catch (DmlException e) {
    System.debug(e.getDmlMessage(0));
}
