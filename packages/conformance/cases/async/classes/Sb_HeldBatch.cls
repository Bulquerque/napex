public class Sb_HeldBatch implements Database.Batchable<SObject>, Database.Stateful {
    Map<String, Exception> held = Sb_Carried.make();

    public List<SObject> start(Database.BatchableContext context) {
        try {
            String nothing;
            nothing.length();
        } catch (Exception e) {
            held.put('raised in start', e);
        }
        return new List<SObject>{ new Account(Name = 'Sb_HeldBatch scope') };
    }

    public void execute(Database.BatchableContext context, List<SObject> scope) {
        try {
            insert new Account();
        } catch (Exception e) {
            held.put('raised in execute', e);
        }
        try {
            throw new Sb_CarriedException('thrown in execute');
        } catch (Exception e) {
            held.put('custom in execute', e);
        }
    }

    public void finish(Database.BatchableContext context) {
        List<Account> rows = new List<Account>();
        for (String key : new List<String>{ 'custom new', 'custom thrown', 'dml new', 'dml thrown', 'dml raised', 'math raised', 'custom caused', 'raised in start', 'raised in execute', 'custom in execute' }) {
            rows.add(new Account(Name = 'Sb_HeldBatch ' + key, Description = Sb_Carried.describe(held.get(key))));
        }
        insert rows;
    }
}
