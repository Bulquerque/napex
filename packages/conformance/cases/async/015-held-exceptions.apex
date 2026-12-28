// What a queueable reads from exceptions it was queued with, thrown or never thrown, against what they read when they were queued.
delete [SELECT Id FROM Account WHERE Name LIKE 'Sb_Carried%'];
Map<String, Exception> held = Sb_Carried.make();
for (String key : held.keySet()) {
    System.debug(key);
    System.debug(Sb_Carried.describe(held.get(key)));
}
System.enqueueJob(new Sb_CarriedJob(held));
for (Exception e : held.values()) {
    if (e instanceof Sb_CarriedException) {
        e.setMessage('changed after enqueue');
    }
}
// next transaction after 60 seconds
for (Account a : [SELECT Name, Description FROM Account WHERE Name LIKE 'Sb_Carried%' AND Name != 'Sb_Carried ok' ORDER BY Name]) {
    System.debug(a.Name);
    System.debug(a.Description);
}
delete [SELECT Id FROM Account WHERE Name LIKE 'Sb_Carried%'];
