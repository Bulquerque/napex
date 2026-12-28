// What finish of a stateful batch reads from exceptions held since the batch was made, or caught in start and execute.
delete [SELECT Id FROM Account WHERE Name LIKE 'Sb_HeldBatch%' OR Name LIKE 'Sb_Carried%'];
Database.executeBatch(new Sb_HeldBatch());
// next transaction after 90 seconds
for (String key : new List<String>{ 'custom new', 'custom thrown', 'dml new', 'dml thrown', 'dml raised', 'math raised', 'custom caused', 'raised in start', 'raised in execute', 'custom in execute' }) {
    String name = 'Sb_HeldBatch ' + key;
    for (Account a : [SELECT Description FROM Account WHERE Name = :name]) {
        System.debug(key);
        System.debug(a.Description);
    }
}
delete [SELECT Id FROM Account WHERE Name LIKE 'Sb_HeldBatch%' OR Name LIKE 'Sb_Carried%'];
